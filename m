From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Mon, 21 Feb 2022 03:35:33 +0000
Message-ID: <161146.rc810755535@nixpkgs.nixlore.dev>
In-Reply-To: <161146.patch.975f7d046375@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev> <161146.patch.975f7d046375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#discussion_r810755535
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -155,24 +155,24 @@ mapAliases ({
> [...]
> +  clangAnalyzer = throw "'clangAnalyzer' has been renamed to/replaced by 'clang-analyzer'"; # Converted to throw 2022-02-21
>    claws-mail-gtk2 = throw "claws-mail-gtk2 was removed to get rid of Python 2, please use claws-mail"; # Added 2021-12-05
>    claws-mail-gtk3 = claws-mail; # Added 2021-07-10
> -  clawsMail = claws-mail; # Added 2016-04-29
> -  clutter_gtk = clutter-gtk; # Added 2018-02-25
> +  clawsMail = throw "'clawsMail' has been renamed to/replaced by 'claws-mail'"; # Converted to throw 2022-02-21
> +  clutter_gtk = throw "'clutter_gtk' has been renamed to/replaced by 'clutter-gtk'"; # Converted to throw 2022-02-21
>    cmakeWithQt4Gui = throw "cmakeWithQt4Gui has been removed in favor of cmakeWithGui (Qt 5)"; # Added 2021-05

Note to self: make the script handle dates without days
