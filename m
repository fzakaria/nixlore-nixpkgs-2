From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 01:25:31 +0000
Message-ID: <222981.rc1230318287@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230318287
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +  #   # The inclusion state for every directory entry
> +  #   { <name> = <tree>; }
> +  #
> +  #   # All files in a directory, recursively.
> +  #   # Semantically this is equivalent to `builtins.readDir path`, but lazier, because
> +  #   # operations that don't require the entry listing can avoid it.
> +  #   # This string is chosen to be compatible with `builtins.readDir` for a simpler implementation
> +  #   "directory";

```suggestion
  #   | "directory";
```
