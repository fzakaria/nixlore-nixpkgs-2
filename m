From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 27 Sep 2023 18:53:50 +0000
Message-ID: <256417.rc1339067329@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339067329
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -474,6 +523,138 @@ done
> [...]
> +expectTrace '{}' '(union ./a ./b)' "$work"' (all files in directory)'
> +rm -rf -- *
> +
> +mkdir -p x/b x/c
> +touch x/a
> +touch a
> +# If all children are either fully excluded or empty directories,
> +# the parent should shown (or rather not shown) as fully excluded

```suggestion
# the parent should be shown (or rather not shown) as fully excluded
```
