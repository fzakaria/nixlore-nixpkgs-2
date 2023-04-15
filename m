From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 09:46:29 +0000
Message-ID: <224248.rc1167466206@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1162665956@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1162665956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167466206
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    url = "https://downloads.sourceforge.net/project/hexahop/${version}/hex-a-hop-${version}.tar.gz";
> +    sha256 = "sha256-fBSvNtgNR0aNofbvoYpM1e8ww4ARlXIvrQUvJqVGLlY=";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://sources.debian.org/data/main/h/hex-a-hop/${version}%2Bgit20140926-1.1/data/hex-a-hop.png";
> +    sha256 = "sha256-Vh/1wwRmC2eSD/+mk1Oqt7EX4a4k++nUAbWQD2P2hNA=";
> +  };

I'll change the link to those (with the sha not the branch though)

https://sourceforge.net/p/hexahop/code/ci/f0ba80de6da8fc073ab818d46361bf8867620ad7/tree/data/hex-a-hop.png
https://sourceforge.net/p/hexahop/code/ci/f0ba80de6da8fc073ab818d46361bf8867620ad7/tree/data/hex-a-hop.desktop
