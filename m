From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-annex: Add shellPath for the git-annex-shell.
Date: Sun, 20 Feb 2022 04:55:32 +0000
Message-ID: <161002.rc810570078@nixpkgs.nixlore.dev>
In-Reply-To: <161002.rc810569078@nixpkgs.nixlore.dev>
References: <161002@nixpkgs.nixlore.dev> <161002.rc810569078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161002#discussion_r810570078
X-GitHub-Login: Chobbes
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

@cdepillabout donezo! :)
