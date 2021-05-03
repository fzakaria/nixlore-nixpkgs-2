From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Mon, 03 May 2021 09:12:00 +0000
Message-ID: <119510.rc624967413@nixpkgs.nixlore.dev>
In-Reply-To: <119510.rc619905344@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev> <119510.rc619905344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#discussion_r624967413
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mx-puppet-discord/generate.sh b/pkgs/servers/mx-puppet-discord/generate.sh
> @@ -0,0 +1,19 @@
> +#!/usr/bin/env nix-shell

I think this is fine for leaf packages (i.e. applications). Thanks for trying with the global nodePackages set, anyway.
