From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 15:20:00 +0000
Message-ID: <119281.rc612546132@nixpkgs.nixlore.dev>
In-Reply-To: <119281.rc612357692@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev> <119281.rc612357692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#discussion_r612546132
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,65 @@
> +{ lib
> +, fetchurl
> +, stdenv
> +, appimageTools
> +, ffmpeg
> +, gtk3
> +, makeWrapper
> +, xdg_utils

BTW, while importing these changes I found another instance of xdg_utils, so self-importing makes sense here.
