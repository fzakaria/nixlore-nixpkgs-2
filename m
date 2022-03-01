From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Tue, 01 Mar 2022 17:20:13 +0000
Message-ID: <151479.rc816983373@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc815902511@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc815902511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r816983373
X-GitHub-Login: vbrandl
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

Done in 9adf5fd3bd6fc366ac009d956314147f41170b14
