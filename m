From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Wed, 16 Nov 2022 19:47:54 +0000
Message-ID: <200737.rc1024441389@nixpkgs.nixlore.dev>
In-Reply-To: <200737.patch.cb0fc208b6fe@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.patch.cb0fc208b6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1024441389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hexgui/default.nix b/pkgs/games/hexgui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-1MroFH2JSEZHFigcsw1+xyHJWEnHTvHmRPVirUgwM6I=";
> +  };
> +
> +  nativeBuildInputs = [ ant jdk makeWrapper ];
> +  buildPhase = "ant";
> +
> +  installPhase = ''
> +    mkdir $out;

```suggestion
    mkdir $out
```
