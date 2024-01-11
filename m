From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusbp: init at 1.3.0 AND pololu-tic: init at 1.8.1
Date: Thu, 11 Jan 2024 16:45:50 +0000
Message-ID: <224796.rc1449132333@nixpkgs.nixlore.dev>
In-Reply-To: <224796.rc1364561837@nixpkgs.nixlore.dev>
References: <224796@nixpkgs.nixlore.dev> <224796.rc1364561837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224796#discussion_r1449132333
X-GitHub-Login: bzizou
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

All done:
- using pkgs/by-name
- added the stepper motor package "pololu-tic" as a separate commit
- using finalAttrs
