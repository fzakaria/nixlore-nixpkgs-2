From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Tue, 15 Nov 2022 09:03:44 +0000
Message-ID: <201135.rc1022516465@nixpkgs.nixlore.dev>
In-Reply-To: <201135.rc1021922732@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.rc1021922732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1022516465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, rustPlatform, stdenv, darwin, installShellFiles }:

I am aware fo the pattern but I don't get why its done. Do people really override frameworks individually? Is this even possible? To me it still looks like cargo culting.
