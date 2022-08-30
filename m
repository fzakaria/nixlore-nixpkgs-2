From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:10:29 +0000
Message-ID: <188272.rc958461315@nixpkgs.nixlore.dev>
In-Reply-To: <188272.r1090277095@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.r1090277095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958461315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/update.py b/pkgs/development/tools/gomod2nix/update.py
> @@ -0,0 +1,64 @@
> +#!/usr/bin/env nix-shell

I would have done this script in bash because we are just shelling out to commands but fine for me.
