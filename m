From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Mon, 26 Apr 2021 04:30:56 +0000
Message-ID: <119510.rc619965211@nixpkgs.nixlore.dev>
In-Reply-To: <119510.rc619905344@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev> <119510.rc619905344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#discussion_r619965211
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mx-puppet-discord/generate.sh b/pkgs/servers/mx-puppet-discord/generate.sh
> @@ -0,0 +1,19 @@
> +#!/usr/bin/env nix-shell

Had a go at doing this, but building it straight from nodePackages complains about missing node-pre-gyp, and overriding that adding it as a build input has mismatched versions of some dependencies, so it hasn't taken into account the lockfile. In short, I'm unable to get this working with the global nodePackages.
