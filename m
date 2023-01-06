From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 06 Jan 2023 23:57:35 +0000
Message-ID: <204198.rc1063891269@nixpkgs.nixlore.dev>
In-Reply-To: <204198.r1239533863@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.r1239533863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1063891269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> +, htmlpagesDocumentation ? false # HTML documentation pages
> +, manpagesDocumentation ? true # Man documentation pages
> +, podpagesDocumentation ? false # POD documentation pages
> +, txtpagesDocumentation ? false # Text documentation pages
> +/*
> + *  External libraries options
> + */
> +, alsa-lib ? null # Alsa in/output support

I don't know if those nulls are acceptable here as an exception to the general rule, but I don't like them.
