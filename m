From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: 0.1.10 -> 0.2.0
Date: Thu, 18 Mar 2021 22:32:01 +0000
Message-ID: <116785.rc597286112@nixpkgs.nixlore.dev>
In-Reply-To: <116785.patch.bfc3efd1561d@nixpkgs.nixlore.dev>
References: <116785@nixpkgs.nixlore.dev> <116785.patch.bfc3efd1561d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116785#discussion_r597286112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -211,12 +211,12 @@ in
>      '';
>    };
>  
> -  pg_query = attrs: lib.optionalAttrs (attrs.version == "1.3.0") {
> +  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.1") {

This change breaks gitlab.

@fpletz @globin @krav @talyz
