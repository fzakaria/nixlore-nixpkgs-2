From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowgger: init at 0.3.1
Date: Fri, 30 Jun 2023 02:43:24 +0000
Message-ID: <240629.rc1247353071@nixpkgs.nixlore.dev>
In-Reply-To: <240629.patch.2fcb62cd72ca@nixpkgs.nixlore.dev>
References: <240629@nixpkgs.nixlore.dev> <240629.patch.2fcb62cd72ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240629#discussion_r1247353071
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flowgger/default.nix b/pkgs/tools/misc/flowgger/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    capnproto
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  # test failed

Why did tests fail?
