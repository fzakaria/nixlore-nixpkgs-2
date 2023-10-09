From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subxt: init at 0.31.0
Date: Mon, 09 Oct 2023 19:44:00 +0000
Message-ID: <231226.rc1350733241@nixpkgs.nixlore.dev>
In-Reply-To: <231226.r1665156291@nixpkgs.nixlore.dev>
References: <231226@nixpkgs.nixlore.dev> <231226.r1665156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231226#discussion_r1350733241
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/subkey/default.nix b/pkgs/development/tools/subkey/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, protobuf
> +, clang
> +, llvmPackages
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "subkey";
> +  version = "2023-05";

Probably needs an update now.
