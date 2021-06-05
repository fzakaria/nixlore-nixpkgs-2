From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.40.1 -> 3.40.2
Date: Sat, 05 Jun 2021 09:59:11 +0000
Message-ID: <125757.r676767656@nixpkgs.nixlore.dev>
In-Reply-To: <125757@nixpkgs.nixlore.dev>
References: <125757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125757#pullrequestreview-676767656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.40/evolution-data-server-3.40.2.news) look okay:

> Evolution-Data-Server 3.40.2 2021-06-04
> ---------------------------------------
>
> - Bug Fixes:
>    - I#334 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/334> - ECredentialsPrompter: Truncate multiline for pasted passwords (Milan Crha)
>    - I#335 <https://gitlab.gnome.org/GNOME/evolution-data-server/issues/335> - CamelFolder: Calls Junk/Not-Junk learn repeatedly (Milan Crha)
>
> - Miscellaneous:
>    - ECollectionBackend: Fix a memory leak (Milan Crha)
>    - gnome_online_accounts_create_client_cb: Prefer g_clear_object() (Milan Crha)
>    - Data Factories: Miscellaneous fixes (Milan Crha)
>    - ECalCache: Drop timezones_lock (Milan Crha)
>    - ECalBackend: Deliver component change notifications in a dedicated thread (Milan Crha)
>    - CardDAV: Recognize OPTIONS 'Bad Request' response as success for Google (Milan Crha)
>    - Fix e_webdav_session_util_item_href_equal() (Milan Crha)
>
> - Translations:
>    - Мирослав Николић (sr)
>    - Kjartan Maraas (nb)
>    - Fabio Tomat (fur)
>    - Fran Dieguez (gl)
>    - Zander Brown (en_GB)
>    - Gianvito Cavasoli (it)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
