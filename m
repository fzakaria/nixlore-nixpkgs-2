From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Wed, 16 Nov 2022 19:47:34 +0000
Message-ID: <200737.rc1024441080@nixpkgs.nixlore.dev>
In-Reply-To: <200737.patch.cb0fc208b6fe@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.patch.cb0fc208b6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1024441080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hexgui/default.nix b/pkgs/games/hexgui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "selinger";
> +    repo = "hexgui";
> +    rev = "d94ce1d35a22dad28d3e7def4d28e6bebd54da9d";
> +    hash = "sha256-1MroFH2JSEZHFigcsw1+xyHJWEnHTvHmRPVirUgwM6I=";
> +  };
> +
> +  nativeBuildInputs = [ ant jdk makeWrapper ];
> +  buildPhase = "ant";

```suggestion
  buildPhase = ''
    ant
  '';
```
