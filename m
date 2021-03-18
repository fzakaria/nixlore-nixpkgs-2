From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: 0.1.10 -> 0.2.0
Date: Thu, 18 Mar 2021 22:38:40 +0000
Message-ID: <116785.rc597288989@nixpkgs.nixlore.dev>
In-Reply-To: <116785.rc597286112@nixpkgs.nixlore.dev>
References: <116785@nixpkgs.nixlore.dev> <116785.rc597286112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116785#discussion_r597288989
X-GitHub-Login: purcell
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

Ah, this is surprising, because just above this in the file is a "gitlab-pg_query" gem config, which I deliberately didn't touch. Perhaps that one is not actually used?
