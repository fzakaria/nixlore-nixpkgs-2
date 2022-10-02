From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Sun, 02 Oct 2022 05:42:24 +0000
Message-ID: <193920.rc985182370@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc985110352@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc985110352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r985182370
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ jdk makeWrapper file ];
> +  buildInputs = [ jdk ];
> +
> +  phases = [ "installPhase" ];

It doesn't seem to be removed
