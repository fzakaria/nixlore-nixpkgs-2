From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] alsaLib: 1.2.4 -> 1.2.5
Date: Fri, 04 Jun 2021 17:54:01 +0000
Message-ID: <125590.rc645752722@nixpkgs.nixlore.dev>
In-Reply-To: <125590.rc645386040@nixpkgs.nixlore.dev>
References: <125590@nixpkgs.nixlore.dev> <125590.rc645386040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125590#discussion_r645752722
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-lib/default.nix
> @@ -2,23 +2,15 @@
> [...]
>      url = "mirror://alsa/lib/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-91VL4aVs3/RotY/BwpuVtkhkxZADjdMJx6l4xxFpCPc=";
> +    sha256 = "067ga0l6zr782kw8jdsqvbb20pcgnl0vkpnnz2n36fq8ii58k4lh";
>    };
>  
>    patches = [
>      ./alsa-plugin-conf-multilib.patch
> -    (fetchpatch {

Ok, removed
