From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 16:13:38 +0000
Message-ID: <226355.c1510423340@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510423340
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> focus

Why am I keep seeing this in recent bugs :upside_down_face: 

> meta_window_unmanage

Can you give the latest gnome-shell & mutter (i.e. latest HEAD commit) a try? I do wish when fixing e.g. https://gitlab.gnome.org/GNOME/mutter/-/issues/2644 this can be fixed as a side effect (well to be fair there is no `g_assertion_message_expr` in your backtrace though so things *should* be different)

~~(Not on GNOME right now and cannot test in the next few hours, it's midnight)~~ Cannot reproduce so far...
