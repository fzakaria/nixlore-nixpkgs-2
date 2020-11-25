From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.38.1 -> 3.38.2
Date: Wed, 25 Nov 2020 00:53:28 +0000
Message-ID: <104827.c733393910@nixpkgs.nixlore.dev>
In-Reply-To: <104827@nixpkgs.nixlore.dev>
References: <104827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104827#issuecomment-733393910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.38/evolution-data-server-3.38.2.news) look okay:

> Evolution-Data-Server 3.38.2 2020-11-20
> ---------------------------------------
> 
> Bug Fixes:
> 	[I#81](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/81) - EReminderWatcher: Triggers an alarm for a removed object (Milan Crha)
> 	[I#257](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/257) - Ineffective refresh of book/calendar meta backends (Milan Crha)
> 	[I#260](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/260) - DAV: Relax collection's item href comparison (Milan Crha)
> 	[I#269](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/269) - EWebDAVSession: Traverse all 'propstat' nodes in the response (Milan Crha)
> 	[I#272](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/272) - WebDAV: Decode URI-s before comparing them (Milan Crha)
> 	[I#273](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/273) - Camel: Save folder changes periodically (Milan Crha)
> 	[M!46](https://gitlab.gnome.org/GNOME/evolution-data-server/merge_requests/46) - camel-internet-address: Annotate methods to fetch strings as transfer none (Corentin Noël)
> 	[M!47](https://gitlab.gnome.org/GNOME/evolution-data-server/merge_requests/47) - e-webdav-session: Fixed wrong annotation (Marco Betschart)
> 	[M!50](https://gitlab.gnome.org/GNOME/evolution-data-server/merge_requests/50) - Added style class to alarm notification window (ptrxyz)
> 	[evo-i#1206](https://gitlab.gnome.org/GNOME/evolution/issues/1206) - Mail: Preserve TABs in plain text body preview (Milan Crha)
> 
> Miscellaneous:
> 	Calendar: Fix a possible leak in e_cal_util_parse_ics_string() (Milan Crha)
> 	ECalCache: Avoid runtime warning from ecc_update_timezones_table() (Milan Crha)
> 	EReminderWatcher: Default alarm range should be from the day begin (Milan Crha)
> 	EBufferTagger: Derive link color from the theme (Milan Crha)
> 	EBook/CalBackend: Correct free function for the pending_operations queue (Milan Crha)
> 
> Translations:
> 	Dušan Kazik (sk)
