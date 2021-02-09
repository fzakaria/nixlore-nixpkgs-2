From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elm-format: 0.8.4 -> 0.8.5
Date: Tue, 09 Feb 2021 09:14:08 +0000
Message-ID: <112457.rc572713044@nixpkgs.nixlore.dev>
In-Reply-To: <112457.rc572702906@nixpkgs.nixlore.dev>
References: <112457@nixpkgs.nixlore.dev> <112457.rc572702906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112457#discussion_r572713044
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/avh4-lib.nix b/pkgs/development/compilers/elm/packages/avh4-lib.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.0.0.1";
> +  src = fetchgit {
> +    url = "https://github.com/avh4/elm-format";
> +    sha256 = "0bcjkcs1dy1csz0mpk7d4b5wf93fsj9p86x8fp42mb0pipdd0bh6";
> +    rev = "80f15d85ee71e1663c9b53903f2b5b2aa444a3be";
> +    fetchSubmodules = true;
> +  };
> +  postUnpack = "sourceRoot+=/avh4-lib; echo source root reset to $sourceRoot";

Ah thanks. I see that repository is now sort of monorepo containing few individual libraries :+1: Makes sense.
