From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Wed, 18 Aug 2021 12:16:00 +0000
Message-ID: <132583.rc691179341@nixpkgs.nixlore.dev>
In-Reply-To: <132583.rc691127628@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev> <132583.rc691127628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#discussion_r691179341
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -710,6 +710,7 @@ rec {
>  
>    mkOptionDefault = mkOverride 1500; # priority of option defaults
>    mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
> +  mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce

oh noes
