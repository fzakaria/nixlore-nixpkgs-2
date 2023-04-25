From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Tue, 25 Apr 2023 13:18:30 +0000
Message-ID: <214720.rc1176506979@nixpkgs.nixlore.dev>
In-Reply-To: <214720.rc1175220893@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev> <214720.rc1175220893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#discussion_r1176506979
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +    python-lsp-jsonrpc
> +    ruff
> +  ];

Are these requests personal preferences or documented somewhere as best practices?
