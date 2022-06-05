From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: init at 0.1.0
Date: Sun, 05 Jun 2022 17:24:06 +0000
Message-ID: <176418.rc889715525@nixpkgs.nixlore.dev>
In-Reply-To: <176418.patch.109e13db2432@nixpkgs.nixlore.dev>
References: <176418@nixpkgs.nixlore.dev> <176418.patch.109e13db2432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176418#discussion_r889715525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/dragonflydb/default.nix b/pkgs/servers/nosql/dragonflydb/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  # Needed exactly 5.4.4 for patch to work
> +  lua = fetchurl {
> +    url = "https://github.com/lua/lua/archive/refs/tags/v5.4.4.tar.gz";
> +    hash = "sha256-L/ibvqIqfIuRDWsAb1ukVZ7c9GiiVTfO35mI7ZD2tFA=";
> +  };
> +in
> +stdenv.mkDerivation {
> +

```suggestion
```
