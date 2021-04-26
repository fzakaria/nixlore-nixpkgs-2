From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Mon, 26 Apr 2021 00:20:18 +0000
Message-ID: <119510.rc619905344@nixpkgs.nixlore.dev>
In-Reply-To: <119510.patch.e14e57fb1989@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev> <119510.patch.e14e57fb1989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#discussion_r619905344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mx-puppet-discord/generate.sh b/pkgs/servers/mx-puppet-discord/generate.sh
> @@ -0,0 +1,19 @@
> +#!/usr/bin/env nix-shell

Why are we not using the global nodePackages?
