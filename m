From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-careful: init at master
Date: Thu, 29 Sep 2022 16:56:49 +0000
Message-ID: <193542.rc983799376@nixpkgs.nixlore.dev>
In-Reply-To: <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
References: <193542@nixpkgs.nixlore.dev> <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193542#discussion_r983799376
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-careful/default.nix b/pkgs/development/tools/rust/cargo-careful/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "cargo-careful";
> +  version = "master";

See comment below for the relevant documentation link.
