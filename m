From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Tue, 11 Jul 2023 19:11:12 +0000
Message-ID: <242522.rc1260167727@nixpkgs.nixlore.dev>
In-Reply-To: <242522.rc1258980814@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.rc1258980814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1260167727
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, pythonPackages
> +, fetchFromGitHub
> +}:
> +
> +with pythonPackages;
> +

fixed
