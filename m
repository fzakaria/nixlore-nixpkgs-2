From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sun, 24 Jan 2021 09:32:32 +0000
Message-ID: <110394.rc563264310@nixpkgs.nixlore.dev>
In-Reply-To: <110394.rc563210003@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev> <110394.rc563210003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#discussion_r563264310
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
> @@ -13,6 +13,7 @@ fi
>  curl -LO $ZIGBEE2MQTT/package.json
>  curl -LO $ZIGBEE2MQTT/npm-shrinkwrap.json
>  
> +which node2nix

oops, indeed, thanks, will fix
