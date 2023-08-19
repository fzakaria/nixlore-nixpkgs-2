From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Sat, 19 Aug 2023 16:31:21 +0000
Message-ID: <249879.rc1299218323@nixpkgs.nixlore.dev>
In-Reply-To: <249879.patch.d84e7a36ca8b@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev> <249879.patch.d84e7a36ca8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#discussion_r1299218323
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/carto/default.nix b/pkgs/development/tools/carto/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  npmDepsHash = "sha256-8M9hze71bQWhyxcXeI/EOr0SQ+tx8Lb9LfvnGxYYo0A=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/mapbox/carto/blob/${src.rev}/CHANGELOG.md";
> +    description = "Fast CSS-like map stylesheets";

While this is in the GitHub "About" section, it is terrible at describing what this program actually does. I propose we keep the old description:
```suggestion
    description = "Mapnik Stylesheet Compiler";
```
