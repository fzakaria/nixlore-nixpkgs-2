From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chewing-editor: init at 0.1.1 Add package `chewing-editor`
Date: Mon, 22 Jun 2020 09:24:00 +0000
Message-ID: <91270.rc443428633@nixpkgs.nixlore.dev>
In-Reply-To: <91270.rc443387087@nixpkgs.nixlore.dev>
References: <91270@nixpkgs.nixlore.dev> <91270.rc443387087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91270#discussion_r443428633
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3400,6 +3400,8 @@ in
>  
>    fcitx-configtool = callPackage ../tools/inputmethods/fcitx/fcitx-configtool.nix { };
>  
> +  chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };

Thanks for telling me that.
(I'm a newbie here. It's the first time that I make a PR in NixOS/nixpkgs.
The second commit actually reflects the suggestions on `default.nix` from some senior developers on Discord on `default.nix`, or the compilation couldn't have passed.)
But it seems that there are several rounds of "sorted sections" in `all-packages.nix`. Where should I put my code in?
