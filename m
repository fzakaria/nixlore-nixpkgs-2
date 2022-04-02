From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1
Date: Sat, 02 Apr 2022 22:20:46 +0000
Message-ID: <166602.rc841125595@nixpkgs.nixlore.dev>
In-Reply-To: <166602.rc840016528@nixpkgs.nixlore.dev>
References: <166602@nixpkgs.nixlore.dev> <166602.rc840016528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166602#discussion_r841125595
X-GitHub-Login: ngerstle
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

Given https://github.com/NixOS/nixpkgs/issues/166658 -> https://bugzilla.redhat.com/show_bug.cgi?id=2013577, I can live with either versioning option, however.
