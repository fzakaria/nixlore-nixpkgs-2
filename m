From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: init at 3.0.0
Date: Sun, 03 Jul 2022 13:22:07 +0000
Message-ID: <179978.rc912486899@nixpkgs.nixlore.dev>
In-Reply-To: <179978.r1026854449@nixpkgs.nixlore.dev>
References: <179978@nixpkgs.nixlore.dev> <179978.r1026854449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179978#discussion_r912486899
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cro-mag-rally/default.nix b/pkgs/games/cro-mag-rally/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-b9yeNdCCifOnjF1Hq5GihTM3dtfhN5cEICgFfEVt6WY=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    SDL2
> +  ];

```suggestion
  buildInputs = [ SDL2 ];
```
