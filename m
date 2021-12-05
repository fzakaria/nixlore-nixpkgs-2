From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zigbee2mqtt: 1.16.2 -> 1.22.1
Date: Sun, 05 Dec 2021 21:48:20 +0000
Message-ID: <148752.rc762619935@nixpkgs.nixlore.dev>
In-Reply-To: <148752.patch.6d1ca973c733@nixpkgs.nixlore.dev>
References: <148752@nixpkgs.nixlore.dev> <148752.patch.6d1ca973c733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148752#discussion_r762619935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
> @@ -1,30 +1,32 @@
> [...]
> +  --composition node.nix \
> +  --lock npm-shrinkwrap.json \
> +  --development \
>    --no-copy-node-env \
> -  --node-env ../../development/node-packages/node-env.nix
> -rm package.json npm-shrinkwrap.json
> +  --node-env ../../development/node-packages/node-env.nix \
> +  --nodejs-14 \

https://nodejs.org/en/about/releases/

Let's go with nodejs-16 if we can.
