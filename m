From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt: include qttranslations properly
Date: Sun, 06 Aug 2023 18:37:15 +0000
Message-ID: <246022.rc1285249942@nixpkgs.nixlore.dev>
In-Reply-To: <246022.rc1285249783@nixpkgs.nixlore.dev>
References: <246022@nixpkgs.nixlore.dev> <246022.rc1285249783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246022#discussion_r1285249942
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -15,6 +15,7 @@
>    # optional dependencies
>  , cups ? null, postgresql ? null
>  , withGtk3 ? false, dconf, gtk3
> +, qttranslations ? null

I think it will break baseScope but I moved things around a bit since the last time I tried. I'll have to double check.
