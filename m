From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: init at 0.6.0
Date: Wed, 20 Sep 2023 18:33:50 +0000
Message-ID: <256033.rc1332033519@nixpkgs.nixlore.dev>
In-Reply-To: <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
References: <256033@nixpkgs.nixlore.dev> <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256033#discussion_r1332033519
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +# Native Build Inputs
> +, cmake
> +, pkg-config
> +, makeWrapper
> +# Dependencies

Instead of `xorg`, list all your dependencies explicitly: `libxcb libX11 xcbutil xcbutilwm libXdmcp libXau` (of course one per line)
