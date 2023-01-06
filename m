From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreth: init at 0.11.5
Date: Fri, 06 Jan 2023 15:21:47 +0000
Message-ID: <208387.rc1063527388@nixpkgs.nixlore.dev>
In-Reply-To: <208387.patch.7bfbdc5fdaaf@nixpkgs.nixlore.dev>
References: <208387@nixpkgs.nixlore.dev> <208387.patch.7bfbdc5fdaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208387#discussion_r1063527388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/coreth/default.nix b/pkgs/applications/networking/coreth/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  subPackages = [
> +    "cmd/abigen"
> +    "plugin"
> +  ];
> +
> +  postInstall = "mv $out/bin/{plugin,evm}";

This should really be a multiline string
