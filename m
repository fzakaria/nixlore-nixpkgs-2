From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 09:42:46 +0000
Message-ID: <165975.c1080431959@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080431959
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, still have not rebuilt my system with this patch. I can only say that GNOME Terminal does print both lines when the script is started through the desktop file in GNOME Shell.

----

`kgx -e "$PWD/test.sh --randomarg"` and `xterm -e "$PWD/test.sh --randomarg"` need to be invoked like this, while `gnome-terminal -- $PWD/test.sh --randomarg`. `io.elementary.terminal` seems to support both formats (`-x` is synonym to `--`). `kgx` and `io.elementary.terminal` do not seem to close the tab after the command finishes, xterm and gnome-terminal do.
