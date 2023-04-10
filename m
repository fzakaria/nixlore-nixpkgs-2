From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authy: 2.2.2 -> 2.2.3
Date: Mon, 10 Apr 2023 14:35:48 +0000
Message-ID: <225550.rc1161773748@nixpkgs.nixlore.dev>
In-Reply-To: <225550@nixpkgs.nixlore.dev>
References: <225550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225550#discussion_r1161773748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -10,12 +10,12 @@
> [...]
> -  rev = "12";
> +  version = "2.2.3";
> +  rev = "18";
>  
>    src = fetchurl {
>      url = "https://api.snapcraft.io/api/v1/snaps/download/H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_${rev}.snap";
> -    sha256 = "sha256-vSbqT2s5lLEU1SSDaC+sS6qt446iSKYUgKudO5WMOu4=";
> +    sha256 = "b4f7dcb26e51c9551ed88b88a066eedd906848465288eedd6369983dfd1139bc";

```suggestion
    hash = "sha256-tPfcsm5RyVUe2IuIoGbu3ZBoSEZSiO7dY2mYPf0RObw=";
```
might as well keep the sri hash
