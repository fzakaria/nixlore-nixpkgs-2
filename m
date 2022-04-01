From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1
Date: Fri, 01 Apr 2022 10:45:23 +0000
Message-ID: <166602.rc840462849@nixpkgs.nixlore.dev>
In-Reply-To: <166602.rc840016528@nixpkgs.nixlore.dev>
References: <166602@nixpkgs.nixlore.dev> <166602.rc840016528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166602#discussion_r840462849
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

Well, I figured we'd just do a hard switch-over - rewrite the module and switch the package at the same time. Unless there are users who use the package without the module, this should work fine. If there are, and they need the legacy package, i guess we need to package both.
