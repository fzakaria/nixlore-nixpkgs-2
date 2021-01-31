From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evolution-ews: 3.36.5 -> 3.38.3
Date: Sun, 31 Jan 2021 11:58:58 +0000
Message-ID: <104115.c770371032@nixpkgs.nixlore.dev>
In-Reply-To: <104115@nixpkgs.nixlore.dev>
References: <104115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104115#issuecomment-770371032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full changelog:

> [Evolution-EWS 3.37.1 2020-04-24](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.37/evolution-ews-3.37.1.news)
> -------------------------------
> 
> Bug Fixes:
> - [I#45](https://gitlab.gnome.org/GNOME/evolution-ews/issues/45) - Event time shifted by an hour after edit for some time zones (Milan Crha)
> 
> 
> [Evolution-EWS 3.37.2 2020-05-29](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.37/evolution-ews-3.37.2.news)
> -------------------------------
> 
> Bug Fixes:
> - [I#99](https://gitlab.gnome.org/GNOME/evolution-ews/issues/99) - All-day events date shown by one day off (Milan Crha)
> - [I#102](https://gitlab.gnome.org/GNOME/evolution-ews/issues/102) - Hidden folders are displayed normally in the UI (Milan Crha)
> - [I#103](https://gitlab.gnome.org/GNOME/evolution-ews/issues/103) - Can't subscribe to a folder of a user whom is not in GAL (Milan Crha)
> 
> Miscellaneous:
> - SetupBuildFlags.cmake: Use -Werror=implicit-function-declaration only for C code compilation (Milan Crha)
> - EEwsNotification: Change how subscription to server change notifications work (Milan Crha)
> - Add parameter check into ews_get_error_code() (Milan Crha)
> 
> 
> 
> [Evolution-EWS 3.37.3 2020-07-03](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.37/evolution-ews-3.37.3.news)
> -------------------------------
> 
> Bug Fixes:
> - [evo-I#982](https://gitlab.gnome.org/GNOME/evolution/issues/982) - 'Message contains'-search broken in 3.36.3 (Milan Crha)
> 
> Miscellaneous:
> - PrintableOptions.cmake: Sync the file with Evolution changes (Milan Crha)
> - camel_ews_folder_new: Remove useless reference on the CamelSettings (Milan Crha)
> 
> Translations:
> - Daniel Șerbănescu (ro)
> 
> 
> 
> [Evolution-EWS 3.37.90 2020-08-07](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.37/evolution-ews-3.37.90.news)
> --------------------------------
> 
> Bug Fixes:
> - [I#66](https://gitlab.gnome.org/GNOME/evolution-ews/issues/66) - Adapt the timezones test (Milan Crha)
> - [I#66](https://gitlab.gnome.org/GNOME/evolution-ews/issues/66) - Correct how tests use uhttpmock (Milan Crha)
> - [I#111](https://gitlab.gnome.org/GNOME/evolution-ews/issues/111) - Correct license comments in the source files (Milan Crha)
> 
> Miscellaneous:
> - Provided SoupAuth might not be always used by libsoup (Milan Crha)
> - Add (disabled by default) Microsoft 365 (Graph API) connector (Milan Crha)
> 
> 
> 
> [Evolution-EWS 3.37.92 2020-09-04](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.37/evolution-ews-3.37.92.news)
> --------------------------------
> 
> Bug Fixes:
> - [I#117](https://gitlab.gnome.org/GNOME/evolution-ews/issues/117) - Task completion date shifted by user's zone UTC offset (Milan Crha)
> - [I#118](https://gitlab.gnome.org/GNOME/evolution-ews/issues/118) - Camel: Claim required credentials when authentication fails (Milan Crha)
> - [eds-I#208](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/208) - Avoid race condition when refreshing collection backend (Milan Crha)
> 
> Translations:
> - Yuri Chornoivan (uk)
> - Zander Brown (en_GB)
> - Piotr Drąg (pl)
> - Daniel Mustieles (es)
> - Rafael Fontenelle (pt_BR)
> 
> 
> 
> [Evolution-EWS 3.38.0 2020-09-11](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.38/evolution-ews-3.38.0.news)
> -------------------------------
> 
> Translations:
> - Mario Blättermann (de)
> - Aurimas Černius (lt)
> 
> 
> 
> [Evolution-EWS 3.38.1 2020-10-02](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.38/evolution-ews-3.38.1.news)
> -------------------------------
> 
> Bug Fixes:
> - [I#120](https://gitlab.gnome.org/GNOME/evolution-ews/issues/120) - Created public folder not visible after restart (Milan Crha)
> - [I#123](https://gitlab.gnome.org/GNOME/evolution-ews/issues/123) - Show HTML Description in calendar entries, when available (Milan Crha)
> - [evo-I#1097](https://gitlab.gnome.org/GNOME/evolution/issues/1097) - Provide HTML invitation description, when available (Milan Crha)
> 
> Miscellaneous:
> - Allow OAuth2 for any server, not only for outlook.office365.com (Milan Crha)
> 
> Translations:
> - Marek Černocký (cs)
> 
> [Evolution-EWS 3.38.2 2020-11-20](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.38/evolution-ews-3.38.2.news)
> -------------------------------
> 
> Bug Fixes:
> - [I#132](https://gitlab.gnome.org/GNOME/evolution-ews/issues/132) - Server-side deleted calendar does not disappear (Milan Crha)
> 
> Miscellaneous:
> - Listen for change notifications only on user folders (Milan Crha)
> - Calendar: Copy 'X-MICROSOFT-SKYPETEAMSMEETINGURL' into 'URL' property (Milan Crha)
> - Preset OAuth2 Client ID for Office365 (EWS) (Milan Crha)
> 
> Translations:
> - Andika Triwidada (id)
> - Anders Jonsson (sv)
> 
> 
> [Evolution-EWS 3.38.3 2021-01-08](https://ftp.gnome.org/pub/GNOME/sources/evolution-ews/3.38/evolution-ews-3.38.3.news)
> -------------------------------
> 
> Bug Fixes:
> - [eds-I#286](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/286) - Skip collection account refresh when parts disabled (Milan Crha)
> 
> Miscellaneous:
> - EEwsNotification: Use proxy settings from the connection object (Milan Crha)
>
