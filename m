From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SoliCurses: init at unstable-2022-02-13
Date: Thu, 13 Oct 2022 03:21:00 +0000
Message-ID: <195694.rc994076527@nixpkgs.nixlore.dev>
In-Reply-To: <195694.patch.4eb8ac55c91e@nixpkgs.nixlore.dev>
References: <195694@nixpkgs.nixlore.dev> <195694.patch.4eb8ac55c91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195694#discussion_r994076527
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/solicurses/default.nix b/pkgs/games/solicurses/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-zWYXpvEnViT/8gsdMU9Ymi4Hw+nwkG6FT/3h5sNMCE4=";
> +  };
> +
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> + # makefile = "build/Makefile";

```suggestion
```
