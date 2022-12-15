From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:47:25 +0000
Message-ID: <205190.rc1049488284@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049488284
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> +#!/usr/bin/env bash
> +
> +# This file implements property tests for the lib/path/default.nix functions.

```suggestion
# Property tests for the path library
```

That may be just me, but "this file" appears to add no information. Imagine having it at the beginning of every file. It's the same as having all book titles say "This book is about X".

I'm also uneasy about hard-coding paths into comments. Those will get stale, I even already found an instance of that in this review. It's not like anyone will look at this file out of context, because without its context it's meaningless anyway. And the context will show this file's path and its neighbors in the tree.
