From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1
Date: Thu, 31 Mar 2022 21:05:09 +0000
Message-ID: <166602.rc840016528@nixpkgs.nixlore.dev>
In-Reply-To: <166602.patch.dd2cab2b5006@nixpkgs.nixlore.dev>
References: <166602@nixpkgs.nixlore.dev> <166602.patch.dd2cab2b5006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166602#discussion_r840016528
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

```suggestion
  version = "17.0.1-legacy";
```
How do we integrate the non-legacy/regular 17.0.1 version, if we implicitly link keycloak-17.0.1 to the legacy package?
