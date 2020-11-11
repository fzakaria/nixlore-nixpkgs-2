From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-static: Add static dependencies to LDFLAGS
Date: Wed, 11 Nov 2020 14:31:31 +0000
Message-ID: <103443.rc521397948@nixpkgs.nixlore.dev>
In-Reply-To: <103443.rc521337999@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev> <103443.rc521337999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443#discussion_r521397948
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -13,6 +13,11 @@
>  , docbook_xml_dtd_44
>  , docbook-xsl-nons
>  , xmlto
> +
> +, withStatic ? false

Didn't know this flag existed, thanks !
