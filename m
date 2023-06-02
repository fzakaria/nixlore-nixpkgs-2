From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pairdrop: init at 1.1.0
Date: Fri, 02 Jun 2023 17:52:17 +0000
Message-ID: <216180.rc1214655900@nixpkgs.nixlore.dev>
In-Reply-To: <216180.patch.bcdb0a42f770@nixpkgs.nixlore.dev>
References: <216180@nixpkgs.nixlore.dev> <216180.patch.bcdb0a42f770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216180#discussion_r1214655900
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pairdrop/default.nix b/pkgs/applications/misc/pairdrop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, nodejs
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "pairdrop";
> +  version = "1.1.0";

Latest version is 1.7.6, can you please update ?
