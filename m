From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 1.0.10
Date: Fri, 29 Jul 2022 14:38:50 +0000
Message-ID: <179081.rc933340977@nixpkgs.nixlore.dev>
In-Reply-To: <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev> <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081#discussion_r933340977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tradingview/default.nix b/pkgs/applications/office/tradingview/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hash = "sha512-UZ8ogKdlmYkeIYC+skqxRPDd1KZYmPv+pbCW7XvvHsCs+ptkbOxaP+M82uHugmPf4aTUVU+0cI3hvjV2kTYkjA==";
> +  };
> +
> +  nativeBuildInputs = [ squashfsTools makeWrapper ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

```suggestion
```
