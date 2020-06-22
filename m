From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Mon, 22 Jun 2020 21:17:09 +0000
Message-ID: <91279.rc443831515@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r443831515
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1506,4 +1506,55 @@ self: super: {
>    # through $PATH but they aren't in $PATH
>    dhall-lsp-server = dontCheck super.dhall-lsp-server;
>  
> +  # hasn't bumped upper bounds
> +  floskell = markUnbroken (dontCheck (doJailbreak super.floskell));
> +
> +  # hasn't bumped upper bounds
> +  monad-dijkstra = markUnbroken (dontCheck (doJailbreak super.monad-dijkstra));

same as above
