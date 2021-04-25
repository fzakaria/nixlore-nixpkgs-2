From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init at 0.1.1
Date: Sun, 25 Apr 2021 10:18:03 +0000
Message-ID: <120521.rc619790375@nixpkgs.nixlore.dev>
In-Reply-To: <120521.rc619782045@nixpkgs.nixlore.dev>
References: <120521@nixpkgs.nixlore.dev> <120521.rc619782045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120521#discussion_r619790375
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/treefmt/default.nix b/pkgs/development/tools/treefmt/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +rustPlatform.buildRustPackage rec {

Syntax highlighting already does this for me. I think this is more a matter of habit?
