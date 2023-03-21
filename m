From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Tue, 21 Mar 2023 02:14:09 +0000
Message-ID: <191207.rc1142831946@nixpkgs.nixlore.dev>
In-Reply-To: <191207.patch.3efc2548381f@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.patch.3efc2548381f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r1142831946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/21.nix b/pkgs/development/libraries/protobuf/21.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, abseil-cpp, ... }:
> +
> +callPackage ./generic-v3-cmake.nix {
> +  version = "21.12";
> +  sha256 = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";

Migrate this to `hash`, please.
