From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 05:36:56 +0000
Message-ID: <196994.c1286483713@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286483713
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Exec=${UNIXBASISROOTNAME} --base %%FILE%%`

This should resolve to `libreoffice -- base %FILE%`

The `suvstituteInPlace` failed after the update, this is how I noticed.

Also the desktop files of this update work without issues on my i3 system.

Ill look into it later. I don't have my laptop on me right now

Edit:

Obviously sometimes it isn't `libreoffice` but the `-dev` version. I'll try to have a fix for it later
