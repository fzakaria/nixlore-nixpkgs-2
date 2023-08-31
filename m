From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.stylelint: use buildNpmPackage
Date: Thu, 31 Aug 2023 14:41:04 +0000
Message-ID: <252461.rc1311741056@nixpkgs.nixlore.dev>
In-Reply-To: <252461.patch.db661a558ae8@nixpkgs.nixlore.dev>
References: <252461@nixpkgs.nixlore.dev> <252461.patch.db661a558ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252461#discussion_r1311741056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/stylelint/default.nix b/pkgs/development/tools/analysis/stylelint/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-tVDhaDeUKzuyJU5ABSOeYgS56BDSJTfjBZdTsuL/7tA=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "CSS linter";

```suggestion
    description = "Mighty CSS linter that helps you avoid errors and enforce conventions";
```
