From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hbase: add settings option for hbase-site.xml
Date: Wed, 17 Nov 2021 12:42:46 +0000
Message-ID: <146343.rc751203230@nixpkgs.nixlore.dev>
In-Reply-To: <146343.patch.cb5f41a0678b@nixpkgs.nixlore.dev>
References: <146343@nixpkgs.nixlore.dev> <146343.patch.cb5f41a0678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146343#discussion_r751203230
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/hbase.nix b/nixos/modules/services/databases/hbase.nix
> @@ -85,6 +89,14 @@ in {
>          '';
>        };
>  
> +      masterInfoPort = mkOption {
> +        type = types.int;

There is a `types.port`.
