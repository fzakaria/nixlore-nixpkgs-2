From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosemd-lsp: init at 0.1.0
Date: Fri, 07 Apr 2023 01:52:58 +0000
Message-ID: <223488.rc1160378467@nixpkgs.nixlore.dev>
In-Reply-To: <223488.patch.5f81e0f316f2@nixpkgs.nixlore.dev>
References: <223488@nixpkgs.nixlore.dev> <223488.patch.5f81e0f316f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223488#discussion_r1160378467
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prosemd-lsp/default.nix b/pkgs/development/tools/misc/prosemd-lsp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    description =
> +      "An experimental proofreading and linting language server for markdown files";
> +    homepage = "https://github.com/kitten/prosemd-lsp";
> +    license = licenses.lgpl21;
> +    maintainers = [ maintainers.caarlos0 ];
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

It's better to move this above the meta.
