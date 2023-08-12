From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Sat, 12 Aug 2023 06:05:52 +0000
Message-ID: <245623.rc1292102338@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283585059@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283585059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1292102338
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ;
> +
> +in {
> +
> +  /*
> +  Add the local files contained in `fileset` to the store as a single store path rooted at `root`.
> +  The name of the store path is always "source".
> +  The result can be turned to the store path string using string interpolation.

Now reworded
