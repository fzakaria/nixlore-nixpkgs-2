From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add libbf, mpdecimal; use packaged libbf for haskellPackages.libbf
Date: Sat, 07 Aug 2021 17:16:59 +0000
Message-ID: <133016.rc684656870@nixpkgs.nixlore.dev>
In-Reply-To: <133016.patch.7a5f5d283dbc@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev> <133016.patch.7a5f5d283dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016#discussion_r684656870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpdecimal/default.nix b/pkgs/development/libraries/mpdecimal/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpdecimal";
> +  version = "2.5.1";
> +
> +  src = fetchurl {
> +    url = "https://www.bytereef.org/software/mpdecimal/releases/mpdecimal-2.5.1.tar.gz";

```suggestion
    url = "https://www.bytereef.org/software/mpdecimal/releases/mpdecimal-${version}.tar.gz";
```
