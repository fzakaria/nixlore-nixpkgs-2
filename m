From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flet: init at 0.6.2
Date: Fri, 05 May 2023 01:31:00 +0000
Message-ID: <229482.rc1185638762@nixpkgs.nixlore.dev>
In-Reply-To: <229482.patch.8700f155c4b7@nixpkgs.nixlore.dev>
References: <229482@nixpkgs.nixlore.dev> <229482.patch.8700f155c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229482#discussion_r1185638762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/repath/default.nix b/pkgs/development/python-modules/repath/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, python3
> +}:
> +
> +with python3.pkgs;

never ever use global with.
