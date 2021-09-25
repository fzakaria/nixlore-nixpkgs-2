From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Sat, 25 Sep 2021 20:58:29 +0000
Message-ID: <139312.rc716097322@nixpkgs.nixlore.dev>
In-Reply-To: <139312.patch.5309818bf744@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev> <139312.patch.5309818bf744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#discussion_r716097322
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -113,11 +113,3 @@ mv bioc-experiment-packages.nix.new bioc-experiment-packages.nix
> [...]
> -
> -## Testing if the Nix-expression could be evaluated {#testing-if-the-nix-expression-could-be-evaluated}
> -
> -```bash
> -nix-build test-evaluation.nix --dry-run
> -```
> -
> -If this exits fine, the expression is ok. If not, you have to edit `default.nix`

I think it's a good idea to mention in which files we put overrides, but with the fullpath.
