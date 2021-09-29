From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: 0.9.2 -> 0.9.5
Date: Wed, 29 Sep 2021 21:44:46 +0000
Message-ID: <139928.rc718907382@nixpkgs.nixlore.dev>
In-Reply-To: <139928.patch.4b6778192ea6@nixpkgs.nixlore.dev>
References: <139928@nixpkgs.nixlore.dev> <139928.patch.4b6778192ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139928#discussion_r718907382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svgcleaner/default.nix b/pkgs/tools/graphics/svgcleaner/default.nix
> @@ -1,22 +1,27 @@
> [...]
> -    sha256 = "1jpnqsln37kkxz98vj7gly3c2170v6zamd876nc9nfl9vns41s0f";
> +    sha256 = "sha256-nc+lKL6CJZid0WidcBwILhn81VgmmFrutfKT5UffdHA=";
>    };
>  
> -  cargoSha256 = "172kdnd11xb2qkklqdkdcwi3g55k0d67p8g8qj7iq34bsnfb5bnr";
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postPatch = ''

Does this work without being cargoPatches?
