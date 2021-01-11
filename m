From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Mon, 11 Jan 2021 23:08:37 +0000
Message-ID: <107182.rc555397593@nixpkgs.nixlore.dev>
In-Reply-To: <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r555397593
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/generic.nix b/pkgs/development/libraries/bashup-events/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +, doCheck ? true
> +, doInstallCheck ? true
> +  # variant-specific
> +, variant
> +, version
> +, branch
> +, rev
> +, hash

It would be simpler to pass the `pname` and `src`. It's a bit of duplication but it would also make things more generic.
