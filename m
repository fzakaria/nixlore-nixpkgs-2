From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Sat, 25 Sep 2021 21:32:17 +0000
Message-ID: <139312.rc716100536@nixpkgs.nixlore.dev>
In-Reply-To: <139312.rc716097322@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev> <139312.rc716097322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#discussion_r716100536
X-GitHub-Login: jbedo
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

Added text describing overrides to docs in latest commit.
