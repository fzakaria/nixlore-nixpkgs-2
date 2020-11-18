From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: 2.0 -> unstable-2019-02-08
Date: Wed, 18 Nov 2020 06:49:53 +0000
Message-ID: <101430.rc525849698@nixpkgs.nixlore.dev>
In-Reply-To: <101430.patch.80c78cc2e4f3@nixpkgs.nixlore.dev>
References: <101430@nixpkgs.nixlore.dev> <101430.patch.80c78cc2e4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101430#discussion_r525849698
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -1,21 +1,22 @@
> [...]
>  , xorg, dmenu, findutils, gnused, coreutils
>  , patches ? null
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "surf";
> -  version = "2.0";
> +  version = "2019-02-08-unstable";

```suggestion
  version = "unstable-2019-02-08";
```
See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
