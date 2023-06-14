From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: init at 21.0.5
Date: Wed, 14 Jun 2023 15:24:51 +0000
Message-ID: <236683.rc1229807332@nixpkgs.nixlore.dev>
In-Reply-To: <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
References: <236683@nixpkgs.nixlore.dev> <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236683#discussion_r1229807332
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semantic-release/default.nix b/pkgs/development/tools/semantic-release/default.nix
> @@ -0,0 +1,35 @@
> +{ cctools, buildNpmPackage, fetchFromGitHub, lib, python3, stdenv }:

One item per line is preferred for a future diff.
