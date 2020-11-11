From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-static: Add static dependencies to LDFLAGS
Date: Wed, 11 Nov 2020 23:50:18 +0000
Message-ID: <103443.rc521710045@nixpkgs.nixlore.dev>
In-Reply-To: <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev> <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443#discussion_r521710045
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -13,6 +13,10 @@
>  , docbook_xml_dtd_44
>  , docbook-xsl-nons
>  , xmlto
> +
> +, libxcb ? null
> +, libXau ? null
> +, libXdmcp ? null

doesn't callPackage pass these in anyways?
