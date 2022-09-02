From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:37:16 +0000
Message-ID: <188272.rc961303593@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958461315@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958461315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961303593
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/update.py b/pkgs/development/tools/gomod2nix/update.py
> @@ -0,0 +1,64 @@
> +#!/usr/bin/env nix-shell

I've ported the update script to bash and it's now using gomod2nix to update itself.
