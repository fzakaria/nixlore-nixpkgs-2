From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusbp: init at 1.3.0 AND pololu-tic: init at 1.8.1
Date: Wed, 18 Oct 2023 21:28:49 +0000
Message-ID: <224796.rc1364561837@nixpkgs.nixlore.dev>
In-Reply-To: <224796.r1686184267@nixpkgs.nixlore.dev>
References: <224796@nixpkgs.nixlore.dev> <224796.r1686184267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224796#discussion_r1364561837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbp/default.nix b/pkgs/development/libraries/libusbp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, udev
> +, cmake
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {

I'd recommend `stdenv.mkDerivation(finalAttrs: {`.
