From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilator: 4.210 -> 4.218
Date: Fri, 28 Jan 2022 10:49:34 +0000
Message-ID: <157122.rc794396239@nixpkgs.nixlore.dev>
In-Reply-To: <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev> <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122#discussion_r794396239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,25 +1,40 @@
> [...]
> +  buildPhase = ''
> +    make -j $NIX_BUILD_CORES
> +  '';
> +
> +  installPhase = ''
> +    make install
> +  '';
> +

```suggestion
```
All of this should happen automatically.
