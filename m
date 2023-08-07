From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Mon, 07 Aug 2023 16:23:35 +0000
Message-ID: <247550.rc1286122831@nixpkgs.nixlore.dev>
In-Reply-To: <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1286122831
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,142 @@
> +{ lib
> +, fetchurl
> +, runCommand
> +
> +  # script interpteers

```suggestion
  # script interpreters
```
