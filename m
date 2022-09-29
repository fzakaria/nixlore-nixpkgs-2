From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 00:59:10 +0000
Message-ID: <192671.rc982973978@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r982973978
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/please/default.nix b/pkgs/tools/security/please/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, nixosTests
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "please";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {

We should use GitLab, since that's the canonical host, and the GitHub repo is just a mirror: https://gitlab.com/edneville/please (see https://gitlab.com/edneville/please#locations).
