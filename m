From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 13:00:56 +0000
Message-ID: <122728.rc640600445@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640600445
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +
> +When you've double-checked these points, go ahead and merge the `haskell-updates` PR.
> +After merging, **make sure not to delete the `haskell-updates` branch**, since it
> +causes all currently open Haskell-related pull-requests to be automatically closed on GitHub.
> +
> +### Additional Info
> +
> +Here are some additional tips that didn't fit in above.

At some point I'd like to add a section about marking packages broken on architectures other than `x86_64-linux`, but since we haven't really come to a conclusion on what to do about that, I haven't added it to this document.
