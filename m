From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Tue, 08 Mar 2022 11:35:06 +0000
Message-ID: <132617.rc821578532@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.459771518d44@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.459771518d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r821578532
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshellMinimal.section.md b/doc/builders/special/mkshellMinimal.section.md
> @@ -0,0 +1,38 @@
> [...]
> +`mkShell` and is useful if you care about your closure size or being very explicit
> +about the dependencies (i.e. coreutils vs. busybox).
> +
> +## Usage {#sec-pkgs-mkShellMinimal-usage}
> +
> +```nix
> +let
> +  nixpkgs = import <nixpkgs> { };

```suggestion
  pkgs = import <nixpkgs> { };
```
Since you use `pkgs.mkShellMinimal` above (and is more idiomatic IMO)
