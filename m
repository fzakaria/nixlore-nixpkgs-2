From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf: 20181024 -> 20210528
Date: Fri, 27 May 2022 22:02:17 +0000
Message-ID: <174977.rc884004025@nixpkgs.nixlore.dev>
In-Reply-To: <174977.patch.4d90143d0d0c@nixpkgs.nixlore.dev>
References: <174977@nixpkgs.nixlore.dev> <174977.patch.4d90143d0d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174977#discussion_r884004025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/common.nix b/pkgs/development/libraries/libdwarf/common.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libdwarf";
> +  inherit version;
> +
> +  src = fetchurl {
> +    inherit url;
> +    inherit sha512;

```suggestion
    inherit url sha512;
```
