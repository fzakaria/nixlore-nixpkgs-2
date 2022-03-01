From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Tue, 01 Mar 2022 17:09:54 +0000
Message-ID: <151479.rc816974887@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc815902511@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc815902511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r816974887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,38 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "psst";
> +  version = "0.1.0";
> +  buildAndTestSubdir = "psst-gui";

Lets move it below cargoSha256 to make that clear.
