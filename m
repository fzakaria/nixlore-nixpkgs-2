From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 11:44:44 +0000
Message-ID: <121407.rc624681034@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624681034
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> [...]
> +    hoogle = all;
> +    hsdns = all;
> +    jailbreak-cabal = all;
> +    language-nix = all;
> +    nix-paths = all;
> +    titlecase = all;
> +  } // {
> +    mergeable = pkgs.releaseTools.aggregate {

Why is this called `mergeable`? I guess this is the equivalent of the `tested` jobset for haskell? The description could probably be better here.
