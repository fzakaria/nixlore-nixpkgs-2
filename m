From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Mon, 23 Nov 2020 14:38:10 +0000
Message-ID: <103822.rc528748565@nixpkgs.nixlore.dev>
In-Reply-To: <103822.rc527280270@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.rc527280270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r528748565
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -7,7 +8,23 @@
>  let
>    list = lib.importJSON ./providers.json;
>  
> -  toDrv = name: data:
> +  buildWithGoModule = name: data:

@kalbasit would you be able to give this a once over. I've address all outstanding comments :bow:
