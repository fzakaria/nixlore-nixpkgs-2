From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse/update.py: fix for nix 2.4/2.5pre
Date: Wed, 17 Nov 2021 01:12:44 +0000
Message-ID: <146325.rc750807852@nixpkgs.nixlore.dev>
In-Reply-To: <146325.patch.090ebba30fbe@nixpkgs.nixlore.dev>
References: <146325@nixpkgs.nixlore.dev> <146325.patch.090ebba30fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146325#discussion_r750807852
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-universal-prefetch/default.nix b/pkgs/tools/package-management/nix-universal-prefetch/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "samueldr";
>      repo = "nix-universal-prefetch";
>      rev = "v${version}";
> -    sha256 = "1nmxp6846ip2x3mibys3ymgi0813g18p9szqnsciiib3dbis4kwf";
> +    sha256 = "sha256-HGn4qHWqpUwlS3yQrD3j5oH0yOlphsoSPD2vkyyRv+0=";

:heavy_check_mark: approving this bit.

I can't say for anything else :).
