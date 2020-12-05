From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.1 -> 1.16.2
Date: Sat, 05 Dec 2020 13:40:02 +0000
Message-ID: <105973.rc536766824@nixpkgs.nixlore.dev>
In-Reply-To: <105973.patch.93d74f6536c6@nixpkgs.nixlore.dev>
References: <105973@nixpkgs.nixlore.dev> <105973.patch.93d74f6536c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105973#discussion_r536766824
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i bash -p nodePackages.node2nix nodejs-12_x curl jq nix-update
> +#! nix-shell -i bash -p nodePackages.node2nix nodejs-12_x curl jq nix-update wget

We might as well rewrite this to use curl, which is already in there.
