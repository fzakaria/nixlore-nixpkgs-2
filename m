From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.38.3 -> 3.38.4
Date: Sun, 14 Feb 2021 17:49:00 +0000
Message-ID: <113123.r590069757@nixpkgs.nixlore.dev>
In-Reply-To: <113123@nixpkgs.nixlore.dev>
References: <113123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113123#pullrequestreview-590069757
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.38/evolution-data-server-3.38.4.news) look okay:


> Evolution-Data-Server 3.38.4 2021-02-12
> ---------------------------------------
> 
> Bug Fixes:
> 
> - [I#293](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/293) - IMAPx: Ignore unexpected untagged LIST/LSUB responses (Milan Crha)
> - [I#296](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/296) - CamelMime*: Annotate the data arrays with element-type uint8 (Corentin Noël)
> - [I#298](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/298) - Flatpak: Share NSS database with the system (Milan Crha)
> - [I#299](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/299) - e_xml_is_element_name: Can fail to match a namespaced node (Milan Crha)
> - [I#300](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/300) - Camel: Conversion between UTF-8 and UTF-7 misbehaves for emoji (Milan Crha)
> 
> Miscellaneous:
> 
> - alarm-notify: Stop using g_application_register() (Milan Crha)
> - alarm-notify: The XDG_CURRENT_DESKTOP env is a list (Sebastien Bacher)
> - CamelFolder: Cancel save of the changes early in the dispose() (Milan Crha)
> - AlarmNotify: The e_alarm_notify_activate() can be called multiple times (Milan Crha)
> 
> Translations:
> 
> - Мирослав Николић (sr)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
