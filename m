From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: init at 1.1.0
Date: Mon, 03 Jan 2022 13:27:39 +0000
Message-ID: <150431.rc777476158@nixpkgs.nixlore.dev>
In-Reply-To: <150431.rc777280628@nixpkgs.nixlore.dev>
References: <150431@nixpkgs.nixlore.dev> <150431.rc777280628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150431#discussion_r777476158
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace , \
> +      --replace '--db "''${NIX_INDEX_DB}"' "" \
> +      --replace nix-locate "${nix-index}/bin/nix-locate" \
> +      --replace fzy "${fzy}/bin/fzy"
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ nix-index fzy ];

Fixed :+1:
