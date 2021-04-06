From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antsimulator: init at 1.2
Date: Tue, 06 Apr 2021 00:05:10 +0000
Message-ID: <118636.rc607402823@nixpkgs.nixlore.dev>
In-Reply-To: <118636.patch.48a2307da5ee@nixpkgs.nixlore.dev>
References: <118636@nixpkgs.nixlore.dev> <118636.patch.48a2307da5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118636#discussion_r607402823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/antsimulator/default.nix b/pkgs/games/antsimulator/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ sfml ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./AntSimulator $out/bin

Maybe the binary should be lowercased.
