From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 26 Jun 2020 07:19:49 +0000
Message-ID: <91279.rc446010867@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r446010867
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -3092,6 +3092,25 @@ self: {
>         license = stdenv.lib.licenses.mit;
>       }) {};
>  
> +  "ChasingBottoms_1_3_1_9" = callPackage

Can you try regenerating this file with the matching all-cabal-hashes version? That would make the PR much nicer to read and decrease the likelihood of rebase issues later on.
