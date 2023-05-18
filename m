From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 19:56:28 +0000
Message-ID: <232699.rc1198248340@nixpkgs.nixlore.dev>
In-Reply-To: <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198248340
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, openssl
> +, libiconv
> +, darwin
> +, stdenv
> +, nix-update-script
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Unlike [buck2](https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-15534815400), we can and should use stable Rust.
