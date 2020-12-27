From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Sun, 27 Dec 2020 08:48:44 +0000
Message-ID: <102490.rc549084781@nixpkgs.nixlore.dev>
In-Reply-To: <102490.patch.2f31938faef0@nixpkgs.nixlore.dev>
References: <102490@nixpkgs.nixlore.dev> <102490.patch.2f31938faef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490#discussion_r549084781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
> @@ -8,7 +8,7 @@
>    kwindowsystem, kxmlgui, sonnet, threadweaver,
>    kcontacts, akonadi, akonadi-calendar, akonadi-contacts,
>    eigen, git, gsl, ilmbase, kproperty, kreport, lcms2, marble, pcre, libgit2, libodfgen,
> -  librevenge, libvisio, libwpd, libwpg, libwps, okular, openexr, openjpeg, phonon,

Another nit: The commit for calligra should explain that openjpeg is used / not used / isn't mandatory for it's build? And that the latest poppler can be used and poppler_0_61 is not needed.
