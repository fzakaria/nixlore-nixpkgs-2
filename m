From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Thu, 15 Jun 2023 09:35:01 +0000
Message-ID: <234888.rc1230734619@nixpkgs.nixlore.dev>
In-Reply-To: <234888.patch.e45eeed3410a@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev> <234888.patch.e45eeed3410a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#discussion_r1230734619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    # TODO: Add vscode-eslint as a dependency
> +    # Eliminate the vscode-eslint bin
> +    sed -i '/^\s*"vscode-eslint-language-server":.*bin\//d' package.json package-lock.json
> +  '';
> +
> +  buildPhase = let
> +    extensions = "${vscode}/lib/vscode/resources/app/extensions";
> +    in ''

```suggestion
  in ''
```
