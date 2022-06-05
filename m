From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 05 Jun 2022 10:27:25 +0000
Message-ID: <167249.rc889676503@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r889676503
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    requests
> +    stem
> +    waitress
> +  ];
> +
> +  # Disable tests because they require network connection
> +  doCheck = false;
> +

You can still add the NixOS test here (see https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking)
