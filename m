From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpris: 0.5 -> 0.8.1
Date: Wed, 10 Aug 2022 21:31:26 +0000
Message-ID: <183114.rc942923581@nixpkgs.nixlore.dev>
In-Reply-To: <183114.patch.957ab7ce0368@nixpkgs.nixlore.dev>
References: <183114@nixpkgs.nixlore.dev> <183114.patch.957ab7ce0368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183114#discussion_r942923581
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -2,21 +2,14 @@
> [...]
>      repo = "mpv-mpris";
>      rev = version;
> -    sha256 = "07p6li5z38pkfd40029ag2jqx917vyl3ng5p2i4v5a0af14slcnk";
> +    sha256 = "ugEiQZA1vQCVwyv3ViM84Qz8lhRvy17vcxjayYevTAs=";
>    };
> -  patches = [
> -    # Enables to "make SCRIPTS_DIR=... install" https://github.com/hoyon/mpv-mpris/pull/38
> -    (fetchpatch {

`fetchpatch` can be removed from inputs
