From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alias: remove deprecations from 2020/2021
Date: Mon, 06 Jun 2022 09:02:02 +0000
Message-ID: <176108.rc889957685@nixpkgs.nixlore.dev>
In-Reply-To: <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
References: <176108@nixpkgs.nixlore.dev> <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176108#discussion_r889957685
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1352,40 +1108,27 @@ mapAliases ({
> [...]
>    transmission_remote_gtk = throw "'transmission_remote_gtk' has been renamed to/replaced by 'transmission-remote-gtk'"; # Converted to throw 2022-02-22
>    transporter = throw "transporter has been removed. It was archived upstream, so it's considered abandoned";
>    trebleshot = throw "trebleshot has been removed. It was archived upstream, so it's considered abandoned";
> -  trilium = throw "trilium has been removed. Please use trilium-desktop instead"; # Added 2020-04-29
>    truecrypt = throw "'truecrypt' has been renamed to/replaced by 'veracrypt'"; # Converted to throw 2022-02-22
> -  tuijam = throw "tuijam has been removed because Google Play Music was discontinued"; # Added 2021-03-07
> -  turbo-geth = throw "turbo-geth has been renamed to erigon"; # Added 2021-08-08
> +  tshark = throw "'tshark' has been renamed to/replaced by 'wireshark-cli'"; # Converted to throw 2022-02-22

Where does this new alias comes from 🤔 ?
