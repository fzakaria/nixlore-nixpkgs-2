From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:58:16 +0000
Message-ID: <205190.rc1049499724@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049499724
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> +#!/usr/bin/env bash
> +
> +# This file implements property tests for the lib/path/default.nix functions.
> +# It generates a lot of random path-like strings and runs the functions on
> +# them, checking that the expected laws of the functions hold
> +#
> +# This file depends on ./generate.awk for random generation
> +# and ./normalise.nix for applying the functions to the generated paths

```suggestion
```

I strongly doubt we should express this in comments. Whenever you change something, you change the code and would have to do double-bookkeeping with the comments for them not to mislead readers when they get stale.
