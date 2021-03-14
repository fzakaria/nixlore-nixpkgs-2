From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Sun, 14 Mar 2021 18:17:06 +0000
Message-ID: <116334.rc593940118@nixpkgs.nixlore.dev>
In-Reply-To: <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r593940118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,85 @@
> +{ stdenv, openjdk, fetchurl, graknHome?"~/.grakn_home", fetchzip}:
> +
> +let graknDir = "grakn-core-all-linux-2.0.0-alpha-9"; # name of the grakn download directory
> +in
> +stdenv.mkDerivation rec {
> +    pname = "grakn";
> +    version = "1.8.4";      # Grakn Version

```suggestion
    version = "1.8.4";
```
