From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-annex: Add shellPath for the git-annex-shell.
Date: Sun, 20 Feb 2022 04:41:44 +0000
Message-ID: <161002.rc810569078@nixpkgs.nixlore.dev>
In-Reply-To: <161002.patch.89eac7cd9117@nixpkgs.nixlore.dev>
References: <161002@nixpkgs.nixlore.dev> <161002.patch.89eac7cd9117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161002#discussion_r810569078
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -92,6 +92,8 @@ self: super: {
>          rm -r $out/doc/?ndroid*
>        '';
>      };
> +
> +    passthru.shellPath = "/bin/git-annex-shell";

Could you add a short comment here explaining this?  (Basically just what you said in the body of your PR)

And could you change the base branch from `master` to `haskell-updates`?  We try to send all haskell-related PRs to the `haskell-updates` branch.
