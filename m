From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jitsi-meet: add passthru.updateScript for all jitsi server components
Date: Sat, 11 Sep 2021 16:32:12 +0000
Message-ID: <137202.rc706632887@nixpkgs.nixlore.dev>
In-Reply-To: <137202.patch.328f25d17f35@nixpkgs.nixlore.dev>
References: <137202@nixpkgs.nixlore.dev> <137202.patch.328f25d17f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137202#discussion_r706632887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jitsi-meet-prosody/update.sh b/pkgs/misc/jitsi-meet-prosody/update.sh
> @@ -0,0 +1,12 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl pup common-updater-scripts

missing gnuawk, coreutils
