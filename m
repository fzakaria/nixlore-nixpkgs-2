From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Sat, 01 Jul 2023 13:15:37 +0000
Message-ID: <240887.rc1248831375@nixpkgs.nixlore.dev>
In-Reply-To: <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev> <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#discussion_r1248831375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -52,301 +54,17 @@ assert !(efiSupport && xenSupport);
> [...]
>    pname = "grub";
> -  inherit version;
> +  version = "unstable-2023-06-23";
>  
> -  src = fetchurl {
> -    url = "mirror://gnu/grub/grub-${version}.tar.xz";
> -    sha256 = "sha256-t56kSvkbk9F80/6Ava5u1DdwZ4qaWuGSzOqAPrtlfuE=";
> +  src = fetchFromSavannah {

```suggestion
  # https://git.savannah.gnu.org/cgit/grub.git/
  src = fetchFromSavannah {
```
