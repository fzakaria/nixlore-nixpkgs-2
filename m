From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcrl2: 201707 -> 202006
Date: Wed, 23 Dec 2020 07:05:18 +0000
Message-ID: <107441.rc547734416@nixpkgs.nixlore.dev>
In-Reply-To: <107441.patch.8b91d886e7c8@nixpkgs.nixlore.dev>
References: <107441@nixpkgs.nixlore.dev> <107441.patch.8b91d886e7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107441#discussion_r547734416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/mcrl2/default.nix b/pkgs/applications/science/logic/mcrl2/default.nix
> @@ -1,19 +1,20 @@
> [...]
> +    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.0.tar.gz";
> +    sha256 = "167ryrzk1a2j53c2j198jlxa98amcaym070gkcj730619gymv5zl";
>    };
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
>    buildInputs = [ cmake libGLU libGL qt5.qtbase boost ];
>  
>    enableParallelBuilding = true;

```suggestion
```

Set by cmake.
