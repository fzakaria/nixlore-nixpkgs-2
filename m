From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.snyk: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:29:02 +0000
Message-ID: <252455.rc1311816969@nixpkgs.nixlore.dev>
In-Reply-To: <252455.patch.23e46addb3a1@nixpkgs.nixlore.dev>
References: <252455@nixpkgs.nixlore.dev> <252455.patch.23e46addb3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252455#discussion_r1311816969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/snyk/default.nix b/pkgs/development/tools/analysis/snyk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-wEXE+dcAfBK7fuoB23RdPSbJCaovB5sXrFO0QGyf+aw=";
> +  };
> +
> +  npmDepsHash = "sha256-j3lMQh8++pb/00d9H2v7QBkpxIJdsuRQoFkNiQbvnF4=";
> +
> +  nativeBuildInputs = [ nodePackages.node-gyp python3 ];

```suggestion
  nativeBuildInputs = [ python3 ];
```
Are you sure that's needed?
