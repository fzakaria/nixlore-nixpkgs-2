From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Fri, 02 Jun 2023 09:24:06 +0000
Message-ID: <234987.rc1214138833@nixpkgs.nixlore.dev>
In-Reply-To: <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1214138833
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
> @@ -78,4 +78,6 @@ self: super: {
>      rum = super.callPackage ./ext/rum.nix { };
>  
>      wal2json = super.callPackage ./ext/wal2json.nix { };
> +
> +    apache_datasketches = super.callPackage ./ext/apache_datasketches.nix { };

Please add this attribute at the right place, even if the file is not sorted alphabetically, it's maybe better to keep it sorted and move this after `age` attribute.
