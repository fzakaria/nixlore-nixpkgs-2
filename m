From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 09:09:19 +0000
Message-ID: <222142.rc1143069117@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143069117
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/lmtx.nix b/pkgs/tools/typesetting/tex/texlive/lmtx.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "contextgarden";
> +    repo = "luametatex";
> +    # no tags
> +    rev = "d61acf6b6f8411eb6be6f958d1309ef829287eb3";
> +    hash = "sha256-Ysq/6ms42rczyHAlSO8qwfMxCNT1fvO+x8nmkmSZR54=";
> +  };
> +
> +  enableParralelBuilding = true;

```suggestion
  enableParallelBuilding = true;
```
