From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Wed, 05 Jul 2023 14:22:26 +0000
Message-ID: <241698.rc1253188126@nixpkgs.nixlore.dev>
In-Reply-To: <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev> <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1253188126
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -166,6 +201,19 @@ buildPythonApplication rec {
>      # Expects `git commit` to fail when `pre-commit` is not in the `$PATH`,
>      # but we use an absolute path so it's not an issue.
>      "test_environment_not_sourced"
> +
> +    # todo: explanations for these

I've added three hooks to the repo and some of these tests assume that I haven't.  Those can be safely ignored.  I am not yet sure that they can *all* be safely ignored.
