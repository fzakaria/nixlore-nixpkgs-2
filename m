From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:33:52 +0000
Message-ID: <245623.rc1307250918@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307250918
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/benchmark.sh b/lib/fileset/benchmark.sh
> @@ -0,0 +1,94 @@
> [...]
> +# [nixpkgs]$ lib/fileset/benchmark.sh HEAD
> +
> +set -euo pipefail
> +shopt -s inherit_errexit dotglob
> +
> +if (( $# == 0 )); then
> +    echo "Usage: $0 HEAD"
> +    echo "Benchmarks the current tree against the HEAD commit, any git ref will work"

```suggestion
    echo "Benchmarks the current tree against the HEAD commit. Any git ref will work."
```
