From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Fri, 10 Nov 2023 11:00:38 +0000
Message-ID: <253203.rc1389253293@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1389253293
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2r-launcher/default.nix b/pkgs/games/am2r-launcher/default.nix
> @@ -0,0 +1,106 @@
> +{ lib
> +, buildDotnetModule
> +, pkgsi686Linux

This can be removed.
(FYI, you can use language servers like `nil` to automatically detect unused inputs)
