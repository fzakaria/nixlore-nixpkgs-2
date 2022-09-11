From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 11 Sep 2022 15:23:16 +0000
Message-ID: <172009.rc967846009@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967846009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -32,8 +32,7 @@ in
>        enable = mkEnableOption "the MongoDB server";
>  
>        package = mkOption {
> -        default = pkgs.mongodb;

We should keep a default package
