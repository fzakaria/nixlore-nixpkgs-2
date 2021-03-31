From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: init at 2.0.2
Date: Wed, 31 Mar 2021 16:46:10 +0000
Message-ID: <118126.rc605058654@nixpkgs.nixlore.dev>
In-Reply-To: <118126.rc604971120@nixpkgs.nixlore.dev>
References: <118126@nixpkgs.nixlore.dev> <118126.rc604971120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118126#discussion_r605058654
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib-ng/default.nix b/pkgs/development/libraries/zlib-ng/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub
> +, cmake, pkg-config
> +, withZlibCompat ? false

Disabled in upstream by default. This option is needed if you completely replace the zlib library. Updated PR.
