From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-cal: init at 0.1.3
Date: Tue, 10 May 2022 14:53:05 +0000
Message-ID: <172187.rc869340228@nixpkgs.nixlore.dev>
In-Reply-To: <172187.patch.485734c2c5af@nixpkgs.nixlore.dev>
References: <172187@nixpkgs.nixlore.dev> <172187.patch.485734c2c5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172187#discussion_r869340228
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-cal/default.nix b/pkgs/tools/misc/gh-cal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, rustPlatform
> +, pkgconfig
> +, openssl
> +,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "gh-cal";
> +  version = "0.1.3";

Based on this, I would propose calling the commit `gh-cal: init at 0.1.3`
