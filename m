From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin: 2017-08-02 -> 0.6
Date: Mon, 26 Apr 2021 12:36:40 +0000
Message-ID: <120735.rc620254461@nixpkgs.nixlore.dev>
In-Reply-To: <120735.patch.6396b6b49a77@nixpkgs.nixlore.dev>
References: <120735@nixpkgs.nixlore.dev> <120735.patch.6396b6b49a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120735#discussion_r620254461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pangolin/default.nix b/pkgs/development/libraries/pangolin/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>      libGL
>      glew
>      xorg.libX11
> -    ffmpeg_3
> +    ffmpeg
>      python3

`python3` doesn't seem to be needed
