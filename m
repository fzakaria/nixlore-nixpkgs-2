From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 05:03:00 +0000
Message-ID: <152069.rc795344625@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795344625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  patches = [
> +    ./setuptools.patch
> +  ];
> +  doCheck = false; # disabled because it requires a ccnet environment
> +
> +
> +  meta = with lib; {

```suggestion
  ];

  doCheck = false; # disabled because it requires a ccnet environment

  meta = with lib; {
```
