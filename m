From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Thu, 26 Nov 2020 11:45:18 +0000
Message-ID: <105021.rc530972324@nixpkgs.nixlore.dev>
In-Reply-To: <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r530972324
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,119 @@
> [...]
> +    .pipe(gulp.dest("./gulpdist/"));
> +});
> +```
> +
> +### Example Full example — *default.nix* {#ex-buildBowerComponentsDefaultNix}
> +```nix
> +{ myWebApp ? { outPath = ./.; name = "myWebApp"; }
> +, pkgs ? import &lt;nixpkgs&gt; {}

```suggestion
, pkgs ? import <nixpkgs> {}
```
