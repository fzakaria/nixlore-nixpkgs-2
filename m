From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearch7: wrap elasticsearch-keystore
Date: Wed, 01 Sep 2021 06:31:52 +0000
Message-ID: <136255.rc699881850@nixpkgs.nixlore.dev>
In-Reply-To: <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
References: <136255@nixpkgs.nixlore.dev> <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136255#discussion_r699881850
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -116,20 +117,20 @@ in {
> [...]
>        type = types.listOf types.str;
>        example = [ "-Djava.net.preferIPv4Stack=true" ];
>      };
>  
>      plugins = mkOption {
>        description = "Extra elasticsearch plugins";
> -      default = [];
> +      default = [ ];

Formatting changes like this as well.
