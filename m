From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fallout2-ce: init at 1.2.0
Date: Thu, 29 Jun 2023 13:56:11 +0000
Message-ID: <239451.rc1246658846@nixpkgs.nixlore.dev>
In-Reply-To: <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev> <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451#discussion_r1246658846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fpattern = fetchFromGitHub {
> +    owner = "Loadmaster";
> +    repo = "fpattern";
> +    rev = "v1.9";
> +    hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
> +  };
> +
> +  buildInputs = [ cmake SDL2 zlib ];

```suggestion
  nativeBuildInputs = [ cmake ];

  buildInputs = [ SDL2 zlib ];
```
