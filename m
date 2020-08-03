From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zigbee2mqtt: 1.14.1 -> 1.14.2
Date: Mon, 03 Aug 2020 14:18:11 +0000
Message-ID: <94583.rc464443122@nixpkgs.nixlore.dev>
In-Reply-To: <94583.rc464411476@nixpkgs.nixlore.dev>
References: <94583@nixpkgs.nixlore.dev> <94583.rc464411476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94583#discussion_r464443122
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
> @@ -0,0 +1,30 @@
> [...]
> +rm package.json npm-shrinkwrap.json
> +
> +{
> +    cd ../../..
> +    nix-update --version "$TARGET_VERSION" --build zigbee2mqtt
> +}
> +
> +git add ./default.nix ./node-packages.nix

Indeed, done!
