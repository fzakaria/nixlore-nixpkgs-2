From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 0.4.0 -> 0.8.0
Date: Sat, 06 May 2023 09:10:36 +0000
Message-ID: <228007.c1537097259@nixpkgs.nixlore.dev>
In-Reply-To: <228007@nixpkgs.nixlore.dev>
References: <228007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228007#issuecomment-1537097259
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apk_unit_test.go is removed so the package does not build (ofborg shows failing failing builds as `neutral` and you probably want to look into it)

```
substitute(): ERROR: file 'pkg/apk/apk_unit_test.go' does not exist
```

https://github.com/NixOS/nixpkgs/blob/317c54005587d35c738766d881d645f4b4b7d540/pkgs/development/tools/apko/default.nix#L44-L48
