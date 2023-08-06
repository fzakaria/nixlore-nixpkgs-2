From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noseyparker: init at 0.11.0
Date: Sun, 06 Aug 2023 12:00:49 +0000
Message-ID: <209415.rc1285208355@nixpkgs.nixlore.dev>
In-Reply-To: <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
References: <209415@nixpkgs.nixlore.dev> <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209415#discussion_r1285208355
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoSha256 = "sha256-JNpTt+Oar/090FyJbUo8MYBJuXKLOIfcm6kJIIgsKyo=";
> +
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ openssl hyperscan ];
> +
> +  meta = with lib; {

Remove `with lib;`
