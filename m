From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 22 May 2023 05:32:29 +0000
Message-ID: <215561.rc1199974438@nixpkgs.nixlore.dev>
In-Reply-To: <215561.patch.d2897cfde88f@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.patch.d2897cfde88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1199974438
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -446,6 +446,7 @@ mapAliases ({
>    ### F ###
>  
>    facette = throw "facette has been removed"; # Added 2020-01-06
> +  faustStk =faustPhysicalModeling; # Added 2023-05-16

Nit: missing space
