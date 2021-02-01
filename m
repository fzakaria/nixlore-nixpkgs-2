From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evolution-ews: 3.36.5 -> 3.38.3
Date: Mon, 01 Feb 2021 16:39:33 +0000
Message-ID: <104115.c770989580@nixpkgs.nixlore.dev>
In-Reply-To: <104115@nixpkgs.nixlore.dev>
References: <104115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104115#issuecomment-770989580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evo and e-d-s changes look fine too so merging as you confirmed it works:

> [Evolution 3.38.3 2021-01-08](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.38/evolution-3.38.3.news)
> ---------------------------
>
> Bug Fixes:
> - [I#1242](https://gitlab.gnome.org/GNOME/evolution/issues/1242) - Tasks: "Uncompleted Tasks" filter does not work as expected (Milan Crha)
> - [I#1243](https://gitlab.gnome.org/GNOME/evolution/issues/1243) - tnef-attachment: Fails to decode some TNEF event attachments (Milan Crha)
> - [I#1259](https://gitlab.gnome.org/GNOME/evolution/issues/1259) - Composer: Body from mailto: URI not enclosed in paragraphs (Milan Crha)
> - [I#1262](https://gitlab.gnome.org/GNOME/evolution/issues/1262) - Composer: Forward -> Redirect includes account signature (Milan Crha)
> - [I#1266](https://gitlab.gnome.org/GNOME/evolution/issues/1266) - Alternative Reply: Do not ellipsize template names (Milan Crha)
> - [I#1286](https://gitlab.gnome.org/GNOME/evolution/issues/1286) - WebView: Change how scheme handlers are registered (Milan Crha)
> - [I#1309](https://gitlab.gnome.org/GNOME/evolution/issues/1309) - templates: Remove signature in $ORIG[quoted-body] (Milan Crha)
> - [I#1312](https://gitlab.gnome.org/GNOME/evolution/issues/1312) - templates: Reply-To field is not copied to the new message (Milan Crha)
>
> Miscellaneous:
> - Add Kabyle translation into the e_supported_locales array (Milan Crha)
> - Composer: UL/OL not wrapped properly in Plain Text mode (Milan Crha)
> - EABContactFormatter: Remove obsolete WebKitGTK code (Milan Crha)
>
> Translations:
> - Carmen Bianca BAKKER (eo)
> - Kjartan Maraas (nb)
> - Onno Giesmann (de)
> - Andika Triwidada (id)
> - Jordi Mas (ca)
>
> [Evolution-Data-Server 3.38.3 2021-01-08](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.38/evolution-data-server-3.38.3.news)
> ---------------------------------------
>
> Bug Fixes:
> - [I#277](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/277) - Reminders: Preselect a reminder in the notification window (Milan Crha)
> - [I#286](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/286) - Skip collection account refresh when parts disabled (Milan Crha)
>
> Miscellaneous:
> - e-categories: Show migration runtime warning only if the file exists (Milan Crha)
> - DataCalView: Created objects could be notified twice (Milan Crha)
> - EReminderWatcher: Add detailed debug prints about the scheduled reminders (Milan Crha)
> - EReminderWatcher: Catch a race condition when creating a calendar view (Milan Crha)
> - alarm-notify: Provide application reference in canberra calls (Milan Crha)
> - CamelMimeFilterToHTML: Change how empty  is recognized (Milan Crha)
> - Addressbook:file backend: Prevent percent letter in photo filename (Milan Crha)
>
> Translations:
> - Juliano de Souza Camargo (pt)
> - Hugo Carvalho (pt)
> - Jordi Mas (ca)
>
