From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:37:54 +0000
Message-ID: <245623.rc1307254288@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307254288
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +      } -> SourceLike
> +
> +    Example:
> +      # Import the current directory into the store but only include files under ./src
> +      toSource { root = ./.; fileset = ./src; }
> +      => "/nix/store/...-source"
> +
> +      # The file set coerced from path ../foo could contain files outside the root ./., which is not allowed

This doesn't seem to fit the code, but I can't figure out what you want to say here.
