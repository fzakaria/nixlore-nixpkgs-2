From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmlir: init at 5.3.0
Date: Thu, 03 Nov 2022 14:01:22 +0000
Message-ID: <199324.rc1012942197@nixpkgs.nixlore.dev>
In-Reply-To: <199324.patch.b0bd0b41ae15@nixpkgs.nixlore.dev>
References: <199324@nixpkgs.nixlore.dev> <199324.patch.b0bd0b41ae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199324#discussion_r1012942197
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocmlir/default.nix b/pkgs/development/libraries/rocmlir/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, hip
> +, python3
> +, rocmVersion ? "5.3.1" # rocMLIR depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
