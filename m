From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1
Date: Thu, 07 Apr 2022 17:54:24 +0000
Message-ID: <166602.rc845420089@nixpkgs.nixlore.dev>
In-Reply-To: <166602.rc840016528@nixpkgs.nixlore.dev>
References: <166602@nixpkgs.nixlore.dev> <166602.rc840016528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166602#discussion_r845420089
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -19,11 +19,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname   = "keycloak";
> -  version = "16.1.0";
> +  version = "17.0.1";

I think it's best to only package one version at a given time to reduce the risk of confusion. We'll have to keep Wildfly going in stable and Quarkus in unstable, but at least they won't have to coexist in the same branch.
