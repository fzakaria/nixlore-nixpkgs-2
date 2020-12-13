From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svt-av1: init at 0.8.6 // ffmpeg-full: enable svt-av1
Date: Sun, 13 Dec 2020 20:52:23 +0000
Message-ID: <104195.rc542003201@nixpkgs.nixlore.dev>
In-Reply-To: <104195.patch.c378a3370599@nixpkgs.nixlore.dev>
References: <104195@nixpkgs.nixlore.dev> <104195.patch.c378a3370599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104195#discussion_r542003201
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12642,6 +12644,7 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
>      libmfx = if stdenv.isDarwin then null else intel-media-sdk;
>      libpulseaudio = if stdenv.isDarwin then null else libpulseaudio;
>      rav1e = if stdenv.isDarwin then null else rav1e;
> +    svt-av1 = if stdenv.isDarwin then null else svt-av1;

This line is not necessary, it builds on darwin. Would you mind removing it?
Besides that, LGTM
