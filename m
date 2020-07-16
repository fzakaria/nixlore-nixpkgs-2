From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Thu, 16 Jul 2020 02:54:59 +0000
Message-ID: <93196.rc455479220@nixpkgs.nixlore.dev>
In-Reply-To: <93196@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r455479220
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -427,6 +427,7 @@ mapAliases ({
>    pinentry_qt = pinentry-qt; # added 2019-10-14
>    pinentry_gnome = pinentry-gnome; # added 2019-10-14
>    pinentry_qt5 = pinentry-qt; # added 2020-02-11
> +  pinentry_efl = pinentry-efl; # added 2020-07-17

No need for alias when `pinentry_efl` was never used.
