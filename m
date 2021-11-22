From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 13:37:46 +0000
Message-ID: <146623.rc754286575@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc754253785@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc754253785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754286575
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libuv zeromq libsodium gss hwloc openssl ];
> +
> +  installPhase = ''
> +    install -vD p2pool $out/bin/p2pool
> +  '';

May you explain why it's necessary? I did this based on the `xmrig` package.
