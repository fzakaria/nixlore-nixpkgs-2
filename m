From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Wed, 02 Mar 2022 10:21:27 +0000
Message-ID: <151479.rc817549368@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc816986412@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc816986412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r817549368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,39 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "psst";
> +  version = "0.1.0";

``unstable-XXXX-XX-XX`` and replace XXXX-XX-XX with the date of the commit.
