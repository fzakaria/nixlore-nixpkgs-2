From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Sat, 19 Aug 2023 16:36:56 +0000
Message-ID: <249879.rc1299218878@nixpkgs.nixlore.dev>
In-Reply-To: <249879.patch.d84e7a36ca8b@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev> <249879.patch.d84e7a36ca8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#discussion_r1299218878
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/carto/default.nix b/pkgs/development/tools/carto/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/mapbox/carto/blob/${src.rev}/CHANGELOG.md";
> +    description = "Fast CSS-like map stylesheets";
> +    homepage = "https://github.com/mapbox/carto";
> +    license = lib.licenses.asl20;
> +    mainProgram = "carto";

Both the package and the binary it provides are called "carto", right? In this case you should remove `mainProgram` as it is unnecessary.
```suggestion
```
