From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixci: init at 0.1.3
Date: Tue, 25 Jul 2023 01:28:50 +0000
Message-ID: <244487.rc1272902813@nixpkgs.nixlore.dev>
In-Reply-To: <244487.rc1272676625@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev> <244487.rc1272676625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487#discussion_r1272902813
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-sM/1G1mf+msWbG4CX/pZNt4FmSKR2hWXdcq5h7W1AM0=";
> +  };
> +
> +  cargoSha256 = "sha256-PKBNQKuWV4PE7iSKr+LugayroFjDBT4/vyyjJiw/E+I=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libiconv openssl ]
> +    ++ lib.optional stdenv.isDarwin Security;

Will do. Just waiting for @ofborg to start and finish [the queued up task](https://github.com/NixOS/nixpkgs/pull/244487/checks?check_run_id=15269845221) (if I push a new commit right now, I believe it will cancel and re-queue it, causing further delays).
