From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmidecode version bump to 3.2.8
Date: Thu, 17 Sep 2020 19:48:50 +0000
Message-ID: <98171.rc490520904@nixpkgs.nixlore.dev>
In-Reply-To: <98171.patch.bb33a0cb9280@nixpkgs.nixlore.dev>
References: <98171@nixpkgs.nixlore.dev> <98171.patch.bb33a0cb9280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98171#discussion_r490520904
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
> @@ -1,13 +1,14 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "dmidecode-3.2";
> -
> +  pname = "dmidecode";
> +  version = "3.2.8";
>    src = fetchurl {
> -    url = "mirror://savannah/dmidecode/${name}.tar.xz";
> +    # Download version in upstream is 3.2. Version 3.2.8 does not come from upstream and was made up to differentiate the applied recommended patches bellow.

```suggestion
    # Download version in upstream is 3.2. Version 3.2.8 does not come from upstream
    # and was made up to differentiate the applied recommended patches below.
```
