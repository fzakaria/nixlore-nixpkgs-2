From: "kbdharun" <kbdharun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tldr: 1.5.0 -> 1.6.0; update homepage link; add @kbdharun to maintainers
Date: Wed, 10 May 2023 06:35:25 +0000
Message-ID: <230914.rc1189418585@nixpkgs.nixlore.dev>
In-Reply-To: <230914.rc1189396243@nixpkgs.nixlore.dev>
References: <230914@nixpkgs.nixlore.dev> <230914.rc1189396243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230914#discussion_r1189418585
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "tldr-pages";
>      repo = "tldr-cpp-client";
>      rev = "v${version}";
> -    sha256 = "sha256-xim5SB9/26FMjLqhiV+lj+Rm5Tk5luSIqwyYb3kXoFY=";
> +    sha256 = "sha256-2cd16cd956d15b1d33d7a5e2a2566500ab5766d2fa1b9ee7e49e64acc0352785";

Updated it, thanks. I forgot to remove the old sha fully.
