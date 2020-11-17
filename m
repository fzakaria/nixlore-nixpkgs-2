From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 17 Nov 2020 10:07:49 +0000
Message-ID: <103997.c728826287@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-728826287
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked for some packages that I maintain, such as `miranda`. This is correct, right?

```nix
  pname = "miranda";
  version = "2.066";
```
