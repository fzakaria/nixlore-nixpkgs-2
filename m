From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ndk: init at 2.12.6
Date: Fri, 03 Feb 2023 05:36:39 +0000
Message-ID: <214122.rc1095372130@nixpkgs.nixlore.dev>
In-Reply-To: <214122.rc1095371167@nixpkgs.nixlore.dev>
References: <214122@nixpkgs.nixlore.dev> <214122.rc1095371167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214122#discussion_r1095372130
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-ndk/default.nix b/pkgs/development/tools/rust/cargo-ndk/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, stdenv
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config

It does work, as there's no native dependencies anymore :)
