From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 15:01:55 +0000
Message-ID: <253132.rc1476171836@nixpkgs.nixlore.dev>
In-Reply-To: <253132.rc1475467170@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev> <253132.rc1475467170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1476171836
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/trrntzip/default.nix b/pkgs/tools/archivers/trrntzip/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "trrntzip";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-EqGvP1HbO2PhSoYelhTY0edfwDg2W6LtjoijCoLL5a4=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ zlib ];

Seems to be a supported compression mode. But I don't see it reflected in the CMAKE files. Maybe we can just leave it be
