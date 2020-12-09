From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-chess: 3.38.0 -> 3.38.1
Date: Wed, 09 Dec 2020 04:29:51 +0000
Message-ID: <106391.c741519146@nixpkgs.nixlore.dev>
In-Reply-To: <106391@nixpkgs.nixlore.dev>
References: <106391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106391#issuecomment-741519146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-chess/3.38/gnome-chess-3.38.1.news) look okay:

> 3.38.1 - December 6, 2020
> =========================
> 
> - Try to make all chess engines easier on Easy and Normal difficulty ([#18](https://gitlab.gnome.org/GNOME/gnome-chess/issues/18))
> - Fix saved timed matches opening as untimed matches ([#45](https://gitlab.gnome.org/GNOME/gnome-chess/issues/45), Amandeep Singh)
> - Fix claim draw dialog appearing every turn after threefold repetition ([#47](https://gitlab.gnome.org/GNOME/gnome-chess/issues/47))
> - Fix bogus "computer player is confused" errors in several situations:
>   - When the engine is stalemated
>   - When starting a new game while the game is paused, if the engine has moved during pause ([#49](https://gitlab.gnome.org/GNOME/gnome-chess/issues/49))
>   - When resigning immediately before the engine moves ([#49](https://gitlab.gnome.org/GNOME/gnome-chess/issues/49))
> - Fix file chooser defaulting to /run when game is saved for a second time under flatpak ([#53](https://gitlab.gnome.org/GNOME/gnome-chess/issues/53))
> - Fix detection of stalled chess engine in untimed games ([#54](https://gitlab.gnome.org/GNOME/gnome-chess/issues/54))
> - Fix claim draw dialog appearing before a forced draw
> - Fix ChessScene removing invalid GSource
>
