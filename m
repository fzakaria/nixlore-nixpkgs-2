From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultGemConfig.pg_query: 2.0.1 -> 2.0.2
Date: Fri, 02 Apr 2021 14:49:37 +0000
Message-ID: <118296.rc606270961@nixpkgs.nixlore.dev>
In-Reply-To: <118296.patch.dde94e3d8322@nixpkgs.nixlore.dev>
References: <118296@nixpkgs.nixlore.dev> <118296.patch.dde94e3d8322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118296#discussion_r606270961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -211,12 +211,12 @@ in
>      '';
>    };
>  
> -  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.1") {
> +  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.2") {

```suggestion
  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.2") rec {
```
