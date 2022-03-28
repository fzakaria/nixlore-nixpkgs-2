From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 09:54:32 +0000
Message-ID: <165975.c1080442811@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080442811
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure, still have not rebuilt my system with this patch.

I am actually testing the change using the "workaround" mentioned in the [upstream issue](https://gitlab.gnome.org/GNOME/glib/-/issues/2618), that is enable `environment.localBinInPath`, run `ln -s /path/to/bin/kgx tilix` in `~/.local/bin`, create the above files, then `gtk-launch test.desktop` :rofl: And yeah I am also seeing `Unknown option --randomarg`.
