From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint-community: init at 0.2.1
Date: Wed, 31 May 2023 19:48:26 +0000
Message-ID: <234895.rc1212233285@nixpkgs.nixlore.dev>
In-Reply-To: <234895@nixpkgs.nixlore.dev>
References: <234895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234895#discussion_r1212233285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-lint/Cargo.lock b/pkgs/tools/nix/nixpkgs-lint/Cargo.lock
> @@ -0,0 +1,715 @@
> [...]
> + "cc",
> + "regex",
> +]
> +
> +[[package]]
> +name = "tree-sitter-nix"
> +version = "0.0.1"
> +source = "git+https://github.com/cstrahan/tree-sitter-nix#1b69cf1fa92366eefbe6863c184e5d2ece5f187d"

This got moved to nix-community. Can't we create a tag there to avoid vendoring the cargo.lock file?
