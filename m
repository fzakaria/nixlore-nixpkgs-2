From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fixes
Date: Mon, 13 Feb 2023 22:52:54 +0000
Message-ID: <216144.rc1105099891@nixpkgs.nixlore.dev>
In-Reply-To: <216144.rc1105098500@nixpkgs.nixlore.dev>
References: <216144@nixpkgs.nixlore.dev> <216144.rc1105098500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216144#discussion_r1105099891
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -321,4 +321,7 @@ self: super: ({
>    # same
>    # https://hydra.nixos.org/build/174540882/nixlog/9
>    jacinda = dontCheck super.jacinda;
> +
> +  # "resource exhausted (Too many open files)' (after 100 tests)"

Possibly, but I thought that was a valid reason to disable tests?
