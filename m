From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Mon, 03 May 2021 09:28:22 +0000
Message-ID: <121407.rc624974889@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624681034@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624681034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624974889
X-GitHub-Login: sternenseemann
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

I've elaborated the description, I hope Hydra can deal with newlines in that field.
