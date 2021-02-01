From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgda6: init at 6.0.0
Date: Mon, 01 Feb 2021 18:42:43 +0000
Message-ID: <111597.rc568054846@nixpkgs.nixlore.dev>
In-Reply-To: <111597.rc568053575@nixpkgs.nixlore.dev>
References: <111597@nixpkgs.nixlore.dev> <111597.rc568053575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111597#discussion_r568054846
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/6.x.nix b/pkgs/development/libraries/libgda/6.x.nix
> @@ -0,0 +1,87 @@
> [...]
> +, libgee
> +, sqlite
> +, gtk-doc
> +, yelp-tools
> +, mysqlSupport ? false
> +, libmysqlclient ? null
> +, postgresSupport ? false
> +, postgresql ? null

What do you mean? Overriding should work just fine, no matter the default value.
