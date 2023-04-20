From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] typst-fmt: init at unstable-2023-04-16
Date: Thu, 20 Apr 2023 08:27:33 +0000
Message-ID: <226469.rc1172254848@nixpkgs.nixlore.dev>
In-Reply-To: <226469.rc1171986198@nixpkgs.nixlore.dev>
References: <226469@nixpkgs.nixlore.dev> <226469.rc1171986198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226469#discussion_r1172254848
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst-fmt/default.nix b/pkgs/tools/typesetting/typst-fmt/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "typst-fmt";
> +  version = "0.1.0";

Thanks very much!
