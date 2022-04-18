From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.11] evolution 3.42.1 -> 3.42.4
Date: Mon, 18 Apr 2022 01:21:40 +0000
Message-ID: <169059.c1101003861@nixpkgs.nixlore.dev>
In-Reply-To: <169059@nixpkgs.nixlore.dev>
References: <169059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169059#issuecomment-1101003861
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> [Evolution-Data-Server 3.42.4 2022-02-11](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.42/evolution-data-server-3.42.4.news)
> ---------------------------------------
>
> Bug Fixes:
> - I#374 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/374> - LDAP: Let open when server is offline and marked for offline work
>
> Miscellaneous:
> - IMAPx: Avoid creating NOSELECT CamelFolder-s
> - CamelMimeFilterCRLF: Correct encoding part of the filter
> - CamelMimeParser: Correct body content parse when CRLF is used
> - camel-net-utils: Allow NULL string arguments in IDNA/ASCII functions

----

> [Evolution 3.42.2 2021-12-03](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.42/evolution-3.42.2.news)
> ---------------------------
>
> Bug Fixes:
> - I#1679 <https://gitlab.gnome.org/GNOME/evolution/issues/1679> - e-convert.js: Do not re-wrap gmail_quote paragraphs (Milan Crha)
> - I#1696 <https://gitlab.gnome.org/GNOME/evolution/issues/1696> - Composer: Consider only accounts, which can send messages (Milan Crha)
> - I#1697 <https://gitlab.gnome.org/GNOME/evolution/issues/1697> - e_text_to_html_full: Use large enough buffer for character escape (Milan Crha)
> - I#1708 <https://gitlab.gnome.org/GNOME/evolution/issues/1708> - Composer: Wrap quoted long words (Milan Crha)
> - I#1712 <https://gitlab.gnome.org/GNOME/evolution/issues/1712> - Tasks: Correct overdue calculation for DATE value type (Milan Crha)
> - I#1714 <https://gitlab.gnome.org/GNOME/evolution/issues/1714> - Composer: Prefer HTML over image on LibreOffice data paste (Milan Crha)
> - I#1715 <https://gitlab.gnome.org/GNOME/evolution/issues/1715> - Calendar: Ensure value type matches for start/end, start/due (Milan Crha)
> - I#1717 <https://gitlab.gnome.org/GNOME/evolution/issues/1717> - ECalModel: Properly show also UTC times (Milan Crha)
> - I#1721 <https://gitlab.gnome.org/GNOME/evolution/issues/1721> - Calendar: Leftover tooltip after event delete (Milan Crha)
>
> Miscellaneous:
> - Misc: Generate appdata <releases/> from the NEWS file (Milan Crha)
> - news-to-appdata: Escape text exported to XML (Milan Crha)
> - flatpak: Update build manifests (Milan Crha)
> - Calendar: Cannot always remove custom reminder message (Milan Crha)
> - Composer: Don't show blockquote indicators on both sides for 6th+ level (Milan Crha)
> - Calendar: Not all task lists included in the task panel (Milan Crha)
> - Load JavaScript plugins for message preview and WebKit editor (Milan Crha)
> - icalendar-importer: Can show incorrect time in imported data preview (Milan Crha)
>
> Translations:
> - Rūdolfs Mazurs (lv)
> - Quentin PAGÈS (oc)

> [Evolution 3.42.3 2022-01-07](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.42/evolution-3.42.3.news)
> ---------------------------
>
> Bug Fixes:
> - I#1571 <https://gitlab.gnome.org/GNOME/evolution/issues/1571> - Broken font settings can break message display
> - I#1729 <https://gitlab.gnome.org/GNOME/evolution/issues/1729> - Composer: Forward can lost unreferenced attachments with Content-ID
> - I#1747 <https://gitlab.gnome.org/GNOME/evolution/issues/1747> - ETableColumnSelector: Correct column names' translation (Ivan Chevychelov)
> - I#1756 <https://gitlab.gnome.org/GNOME/evolution/issues/1756> - Mail: Let always available Go To->Previous/Next Unread Message
> - I#1757 <https://gitlab.gnome.org/GNOME/evolution/issues/1757> - Add icons for mail-smart-backward and mail-smart-forward
> - I#1758 <https://gitlab.gnome.org/GNOME/evolution/issues/1758> - Calendar: Adapt to libical 3.0.12 change
>
> Translations:
> - Gianvito Cavasoli (it)

> [Evolution 3.42.4 2022-02-11](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.42/evolution-3.42.4.news)
> ---------------------------
>
> Bug Fixes:
> - I#1763 <https://gitlab.gnome.org/GNOME/evolution/issues/1763> - Composer: Correct line wrapping with a link followed by a text
> - I#1783 <https://gitlab.gnome.org/GNOME/evolution/issues/1783> - EShell not emitting activate signal
>
> Miscellaneous:
> - Use gtk_widget_is_visible() instead of gtk_widget_get_visible() on some places
> - Composer: Backup from toplevel BLOCKQUOTE on split for Undo/Redo
> - Composer: Special-case requote of BLOCKQUOTE nodes in Plain Text mode
> - Composer: Various changes for Plain Text re-quote
> - ECompEditor: Timezone can be reset on component save
>
> Translations:
> - Boyuan Yang (zh_CN)
> - rofiquzzaki rofiquzzaki (id)

-----

> [Evolution-EWS 3.42.3 2022-01-07](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.42/evolution-ews-3.42.3.news)
> -------------------------------
>
> Bug Fixes:
> - I#174 <https://gitlab.gnome.org/GNOME/evolution-ews/issues/174> - Silently retry on I/O errors (like 'Connection terminated unexpectedly')
>
> Miscellaneous:
> - Misc: Hide some headers' value in EWS_DEBUG=2 output

> [Evolution-EWS 3.42.4 2022-02-11](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.42/evolution-ews-3.42.4.news)
> -------------------------------
>
> Bug Fixes:
> - I#77 <https://gitlab.gnome.org/GNOME/evolution-ews/issues/77> - Can sometimes stop listening for server notifications
>
> Miscellaneous:
> - Misc: Correct response print in debug output
> - Retry on Unauthorized response when server disconnected
> - e-ews-connection: Clear cached connection before sending a request
>
> Translations:
> - Daniel Șerbănescu (ro)
>
>
