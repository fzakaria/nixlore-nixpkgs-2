From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-rom-manager: init at 2.3.40
Date: Tue, 19 Jul 2022 03:52:18 +0000
Message-ID: <182036.rc924033987@nixpkgs.nixlore.dev>
In-Reply-To: <182036@nixpkgs.nixlore.dev>
References: <182036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182036#discussion_r924033987
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam-rom-manager/default.nix b/pkgs/games/steam-rom-manager/default.nix
> @@ -0,0 +1,30 @@
> +{ appimageTools, lib, fetchurl }:

the standard is to include `lib` first, then the rest ordered by usage.
