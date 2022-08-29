From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GDM 42.0 due to bug with multiple displays
Date: Mon, 29 Aug 2022 20:15:24 +0000
Message-ID: <175920.c1230813353@nixpkgs.nixlore.dev>
In-Reply-To: <175920@nixpkgs.nixlore.dev>
References: <175920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175920#issuecomment-1230813353
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From simple empirical evidence (repeatedly plugging and unplugging my external monitor while logged into GNOME session), simply patching GDM with [commit 1](https://gitlab.gnome.org/GNOME/gdm/-/commit/dba05ca9da4200eb789a87a4493a090d2ce5d224.diff) seems to have done the trick.
