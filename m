From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Thu, 19 Nov 2020 23:51:01 +0000
Message-ID: <103822.rc527280270@nixpkgs.nixlore.dev>
In-Reply-To: <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r527280270
X-GitHub-Login: kalbasit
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

The `name` is not used. Am I missing something? :thinking:
