From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uim: disable qt support
Date: Thu, 14 Sep 2023 18:16:47 +0000
Message-ID: <255091.rc1326356000@nixpkgs.nixlore.dev>
In-Reply-To: <255091.rc1325756703@nixpkgs.nixlore.dev>
References: <255091@nixpkgs.nixlore.dev> <255091.rc1325756703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255091#discussion_r1326356000
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -6,7 +6,7 @@
>  , withGtk ? true
>  , withGtk2 ? withGtk, gtk2 ? null
>  , withGtk3 ? withGtk, gtk3 ? null
> -, withQt ? true
> +, withQt ? false # qt5 is broken and qt4 removed -> No qt support possible

It doesn't build. That's broken to me. It wasn't enabled before because of some build issue and I don't know this package.

I'm not taking ownership of qt5 support in uim. If you're inclined to, feel free, but I'm not.
