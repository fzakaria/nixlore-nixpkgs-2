From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint_d: repackage using buildNpmPackage
Date: Fri, 26 May 2023 09:08:41 +0000
Message-ID: <234166.rc1206468467@nixpkgs.nixlore.dev>
In-Reply-To: <234166.patch.89250966ad7a@nixpkgs.nixlore.dev>
References: <234166@nixpkgs.nixlore.dev> <234166.patch.89250966ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234166#discussion_r1206468467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eslint_d/default.nix b/pkgs/development/tools/eslint_d/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "eslint_d";
> +  version = "12.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mantoni";
> +    repo = "${pname}.js";

```suggestion
    repo = "eslint_d.js";
```
