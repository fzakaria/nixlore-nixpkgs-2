From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution: 3.42.1 -> 3.42.2
Date: Wed, 08 Dec 2021 07:48:19 +0000
Message-ID: <149534.r826100740@nixpkgs.nixlore.dev>
In-Reply-To: <149534@nixpkgs.nixlore.dev>
References: <149534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149534#pullrequestreview-826100740
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.42/evolution-3.42.2.news) look okay:

- Bug Fixes:
	- I#1679 <https://gitlab.gnome.org/GNOME/evolution/issues/1679> - e-convert.js: Do not re-wrap gmail_quote paragraphs (Milan Crha)
	- I#1696 <https://gitlab.gnome.org/GNOME/evolution/issues/1696> - Composer: Consider only accounts, which can send messages (Milan Crha)
	- I#1697 <https://gitlab.gnome.org/GNOME/evolution/issues/1697> - e_text_to_html_full: Use large enough buffer for character escape (Milan Crha)
	- I#1708 <https://gitlab.gnome.org/GNOME/evolution/issues/1708> - Composer: Wrap quoted long words (Milan Crha)
	- I#1712 <https://gitlab.gnome.org/GNOME/evolution/issues/1712> - Tasks: Correct overdue calculation for DATE value type (Milan Crha)
	- I#1714 <https://gitlab.gnome.org/GNOME/evolution/issues/1714> - Composer: Prefer HTML over image on LibreOffice data paste (Milan Crha)
	- I#1715 <https://gitlab.gnome.org/GNOME/evolution/issues/1715> - Calendar: Ensure value type matches for start/end, start/due (Milan Crha)
	- I#1717 <https://gitlab.gnome.org/GNOME/evolution/issues/1717> - ECalModel: Properly show also UTC times (Milan Crha)
	- I#1721 <https://gitlab.gnome.org/GNOME/evolution/issues/1721> - Calendar: Leftover tooltip after event delete (Milan Crha)

- Miscellaneous:
	- Misc: Generate appdata <releases/> from the NEWS file (Milan Crha)
	- news-to-appdata: Escape text exported to XML (Milan Crha)
	- flatpak: Update build manifests (Milan Crha)
	- Calendar: Cannot always remove custom reminder message (Milan Crha)
	- Composer: Don't show blockquote indicators on both sides for 6th+ level (Milan Crha)
	- Calendar: Not all task lists included in the task panel (Milan Crha)
	- Load JavaScript plugins for message preview and WebKit editor (Milan Crha)
	- icalendar-importer: Can show incorrect time in imported data preview (Milan Crha)

- Translations:
	- Rūdolfs Mazurs (lv)
	- Quentin PAGÈS (oc)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
