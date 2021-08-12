From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listadmin: init at 2.73
Date: Thu, 12 Aug 2021 08:56:58 +0000
Message-ID: <133596.rc687522091@nixpkgs.nixlore.dev>
In-Reply-To: <133596.rc687512642@nixpkgs.nixlore.dev>
References: <133596@nixpkgs.nixlore.dev> <133596.rc687512642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133596#discussion_r687522091
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/listadmin/default.nix b/pkgs/applications/networking/listadmin/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [ perlPackages.perl ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  configurePhase = ''
> +  '';
> +
> +  buildPhase = ''

Then it calls `make` and that does stuff that isn't needed and prints warning. I’ll add a comment.
