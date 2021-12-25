From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Sat, 25 Dec 2021 05:00:04 +0000
Message-ID: <151575.rc775107669@nixpkgs.nixlore.dev>
In-Reply-To: <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev> <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#discussion_r775107669
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tworld2/default.nix b/pkgs/games/tworld2/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    url = "https://tw2.bitbusters.club/downloads/tworld-${version}-src.tar.gz";
> +    sha256 = "sha256:1y55v2shk2xxcds7bdwdjaq9lka31sgdp2469zqnvldchwbvcb2i";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +

Not used anymore.

```suggestion
```
