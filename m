From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Sun, 03 Oct 2021 20:02:28 +0000
Message-ID: <140406.rc720879542@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.467c3cc4cd9d@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.467c3cc4cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r720879542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/keycloak-discord/default.nix b/pkgs/servers/keycloak/keycloak-discord/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keycloak-discord";
> +  version = "0.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-ear-0.3.1.ear";

```suggestion
    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-ear-${version}.ear";
```
