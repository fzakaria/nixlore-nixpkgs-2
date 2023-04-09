From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sun, 09 Apr 2023 02:03:54 +0000
Message-ID: <220812.rc1161180587@nixpkgs.nixlore.dev>
In-Reply-To: <220812.patch.3efea7f0eacb@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev> <220812.patch.3efea7f0eacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#discussion_r1161180587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
> @@ -75,4 +75,7 @@ self: super: {
>      rum = super.callPackage ./ext/rum.nix { };
>  
>      wal2json = super.callPackage ./ext/wal2json.nix { };
> +
> +    promscale_extension = super.callPackage ./ext/promscale_extension.nix { };

Please sort this
