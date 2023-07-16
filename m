From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tijolo: init at 0.7.3
Date: Sun, 16 Jul 2023 13:56:47 +0000
Message-ID: <243768.rc1264689302@nixpkgs.nixlore.dev>
In-Reply-To: <243768.rc1264682656@nixpkgs.nixlore.dev>
References: <243768@nixpkgs.nixlore.dev> <243768.rc1264682656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243768#discussion_r1264689302
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tijolo/default.nix b/pkgs/applications/editors/tijolo/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [ wrapGAppsHook ]
> +    ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
> +  buildInputs = [ vte libgit2 gtksourceview4 editorconfig-core-c ];
> +
> +  format = "make";
> +  shardsFile = ./tijolo-shards.nix;
> +
> +  doCheck = false;

I will try, thank you for your help.
