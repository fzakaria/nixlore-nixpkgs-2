From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgda6: init at 6.0.0
Date: Mon, 01 Feb 2021 18:40:39 +0000
Message-ID: <111597.rc568053575@nixpkgs.nixlore.dev>
In-Reply-To: <111597.patch.4d77a1ef3948@nixpkgs.nixlore.dev>
References: <111597@nixpkgs.nixlore.dev> <111597.patch.4d77a1ef3948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111597#discussion_r568053575
X-GitHub-Login: SuperSandro2000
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

```suggestion
, mysqlSupport ? false
, libmysqlclient
, postgresSupport ? false
, postgresql
```

that messes with overriding inputs.
