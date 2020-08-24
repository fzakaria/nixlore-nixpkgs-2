From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kdeApplications: 20.04.3 -> 20.08.0
Date: Mon, 24 Aug 2020 16:53:32 +0000
Message-ID: <95893.rc475756794@nixpkgs.nixlore.dev>
In-Reply-To: <95893.patch.c38e95e69727@nixpkgs.nixlore.dev>
References: <95893@nixpkgs.nixlore.dev> <95893.patch.c38e95e69727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95893#discussion_r475756794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
> @@ -3,11 +3,8 @@
>  , libatasmart, parted
>  , utillinux }:
>  
> -let
> +stdenv.mkDerivation rec {
>    pname = "kpmcore";

name was being used,
```
undefined variable 'name' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/pkgs/development/libraries/kpmcore/default.nix:11:58
```
