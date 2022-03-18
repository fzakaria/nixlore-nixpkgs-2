From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 18 Mar 2022 17:18:23 +0000
Message-ID: <141583.rc830203468@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r830203468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  autoreconfHook,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "preload";
> +  version = "0.6.4";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/preload/preload-${version}.tar.gz";
```
