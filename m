From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Tue, 30 Aug 2022 17:55:59 +0000
Message-ID: <188994.rc958776123@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc958772512@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc958772512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r958776123
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayest-workstyle.nix b/pkgs/applications/window-managers/sway/swayest-workstyle.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "swayest-workstyle";
> +  version = "1.2.7";

Wow that really just landed while I was packaging huh? Let me test and update.
