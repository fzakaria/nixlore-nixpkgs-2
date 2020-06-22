From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chewing-editor: init at 0.1.1 Add package `chewing-editor`
Date: Mon, 22 Jun 2020 08:11:46 +0000
Message-ID: <91270.rc443387087@nixpkgs.nixlore.dev>
In-Reply-To: <91270.patch.bb63d0fcb538@nixpkgs.nixlore.dev>
References: <91270@nixpkgs.nixlore.dev> <91270.patch.bb63d0fcb538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91270#discussion_r443387087
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3400,6 +3400,8 @@ in
>  
>    fcitx-configtool = callPackage ../tools/inputmethods/fcitx/fcitx-configtool.nix { };
>  
> +  chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };

I believe that we have a general recommendation that the entries in all-packages.nix should roughly be alphabetically sorted. (This recommendation does not seem to be followed through rigorously, perhaps someone more experienced can give an indication why.)
