From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.matplotx: init at 0.3.10
Date: Wed, 19 Apr 2023 15:37:55 +0000
Message-ID: <227075.rc1171526125@nixpkgs.nixlore.dev>
In-Reply-To: <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
References: <227075@nixpkgs.nixlore.dev> <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227075#discussion_r1171526125
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotx/default.nix b/pkgs/development/python-modules/matplotx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    numpy
> +    networkx
> +    pypng
> +    scipy

These packages are optional dependencies so they should be added to `passthru.optional-dependencies`.
See, [17.27.2.3.2. Optional extra dependencies](https://nixos.org/manual/nixpkgs/stable/#reference)
