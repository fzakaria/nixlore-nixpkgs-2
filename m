From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinned a few packages that relied on pyjwt1
Date: Tue, 18 May 2021 02:01:49 +0000
Message-ID: <123430.rc633978455@nixpkgs.nixlore.dev>
In-Reply-To: <123430.patch.c4d108d26dc6@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev> <123430.patch.c4d108d26dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430#discussion_r633978455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
> @@ -43,6 +43,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/mdz/python-smarttub";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ fab ];
> -    broken = pyjwt.version != "1.7.1";
> +    broken = pyjwt1.version != "1.7.1";

```suggestion
```

I think we can drop that, since the 1.x series will probably not receive an update anyway.
