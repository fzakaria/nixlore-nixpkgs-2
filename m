From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wormhole-william: init at v1.0.4
Date: Wed, 15 Jul 2020 12:52:56 +0000
Message-ID: <93030.rc455027407@nixpkgs.nixlore.dev>
In-Reply-To: <93030.patch.3993e223ff3b@nixpkgs.nixlore.dev>
References: <93030@nixpkgs.nixlore.dev> <93030.patch.3993e223ff3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93030#discussion_r455027407
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wormhole-william/default.nix b/pkgs/tools/networking/wormhole-william/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1v6kw10gqhyd1adj0wwrr5bmpjqbshdnywsrjpqgg9bl61m5j3wr";
> +  };
> +
> +  vendorSha256 = "1niky252gcxai6vz0cx7pvflg530bc1lmcd2wm2hqg6446r1yxsq";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/psanford/wormhole-william";
> +    description = "End-to-end encrypted file transfers.";

`meta.description` should not have a period at the end, could you remote it?
