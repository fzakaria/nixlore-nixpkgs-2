From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Mon, 02 Oct 2023 22:48:08 +0000
Message-ID: <256417.rc1343234265@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339097217@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339097217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1343234265
X-GitHub-Login: fricklerhandwerk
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
> +      null
> +  */
> +  trace =

Right, therefore I was asking (not explicitly enough unfortunately) whether it would make sense to remove what's currently `trace` and rename `traceVal` to `trace`. What's currently `traceVal` seems to be much more obviously useful.
