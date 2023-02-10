From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 03:27:42 +0000
Message-ID: <153098.rc1102238644@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc876497331@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc876497331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r1102238644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -28,6 +29,28 @@ in
>          '';
>        };
>  
> +      mountAtMedia = mkOption {

1. Why such an option to begin with? It became so popular?
2. Why just stop it here? Why not make it configurable? Why not allow me to mount it on `/media/pendrives/` or anything the user would like?

This way, a good name would be "mountDirectory" or "mountRoot"...
