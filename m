From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Tue, 03 Oct 2023 15:47:06 +0000
Message-ID: <256417.rc1344331293@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1344331293
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -278,4 +281,115 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +      trace: /home/user/src/myProject
> +      trace: - Makefile (regular)
> +      trace: - src (all files in directory)
> +      trace: - tests
> +      trace:   - run.sh (regular)
> +      "/nix/store/...-source"
> +  */
> +  traceVal =

```suggestion
  internalTrace =
```
