From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmwareLinuxNonfree: 2021-09-19 -> 20211027
Date: Wed, 27 Oct 2021 18:36:29 +0000
Message-ID: <143195.rc737745268@nixpkgs.nixlore.dev>
In-Reply-To: <143195.patch.8c0c31d54526@nixpkgs.nixlore.dev>
References: <143195@nixpkgs.nixlore.dev> <143195.patch.8c0c31d54526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143195#discussion_r737745268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  stdenvNoCC.mkDerivation rec {
>    pname = "firmware-linux-nonfree";
> -  version = "2021-09-19";
> +  version = "2021-10-27";
>  
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
>      rev = "refs/tags/" + lib.replaceStrings [ "-" ] [ "" ] version;

```suggestion
    rev = "refs/tags/${version}";
```
