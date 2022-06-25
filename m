From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmenu: init at 3.0.1
Date: Sat, 25 Jun 2022 10:48:06 +0000
Message-ID: <178812.rc906667528@nixpkgs.nixlore.dev>
In-Reply-To: <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
References: <178812@nixpkgs.nixlore.dev> <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178812#discussion_r906667528
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/pmenu/default.nix b/pkgs/tools/X11/pmenu/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, writeText

This input is not being used.
