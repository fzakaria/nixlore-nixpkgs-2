From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: init at unstable-2022-06-05
Date: Thu, 25 Aug 2022 19:37:51 +0000
Message-ID: <186398.rc955352962@nixpkgs.nixlore.dev>
In-Reply-To: <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
References: <186398@nixpkgs.nixlore.dev> <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186398#discussion_r955352962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-TziP7n9Xgi/wHaiF/NI6noMp1iR6vRuAXxvKJwQHbTw=";
> +
> +  OPENSSL_NO_VENDOR = true;
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  buildInputs = [ openssl ];

Can you try to fix the darwin build by adding ``Security`` framework for darwin only?
