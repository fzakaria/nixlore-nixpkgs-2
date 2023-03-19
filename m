From: "dehesselle" <dehesselle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: 0.5.16 -> 0.5.17
Date: Sun, 19 Mar 2023 16:02:22 +0000
Message-ID: <221519.c1475303911@nixpkgs.nixlore.dev>
In-Reply-To: <221519@nixpkgs.nixlore.dev>
References: <221519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221519#issuecomment-1475303911
X-GitHub-Login: dehesselle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] you have to set `$GSETTINGS_SCHEMA_DIR` manually. But I doubt that's the case for other Gtk apps on macOS.

That is absolutely the case for all Gtk apps (that use GSettings) if you wish to make them relocatable on macOS. You do have different options though, e.g. I prefer setting `XDG_DATA_DIRS` instead.
