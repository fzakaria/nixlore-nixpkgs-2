From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 08:05:44 +0000
Message-ID: <121407.rc624651867@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624643216@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624643216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624651867
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,206 @@
> [...]
> +    nix-paths = all;
> +    titlecase = all;
> +  } // {
> +    mergeable = pkgs.releaseTools.aggregate {
> +      name = "haskell-updates-mergeable";
> +      meta = {
> +        description = "Critical packages and tests for a haskell-updates merge";
> +        maintainers = [ lib.maintainers.sternenseemann ];

I just went ahead and added a haskell maintainer team in `lib.teams`.
