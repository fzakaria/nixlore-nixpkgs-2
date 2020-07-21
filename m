From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom (text editor) crashes when attempting to use the open-file dialogue
Date: Tue, 21 Jul 2020 22:38:12 +0000
Message-ID: <93605.c662142528@nixpkgs.nixlore.dev>
In-Reply-To: <93605@nixpkgs.nixlore.dev>
References: <93605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93605#issuecomment-662142528
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped all the binaries for `org.gnome` and found:

`share/atom/atom`:
- org.gnome.desktop.wm.preferences
- org.gnome.SessionManager
- org.gnome.system.proxy

but adding `gsettings-desktop-schemas` to `buildInputs` doesn't fix the crash. I'm not too familiar with packaging GNOME applications, so I don't know how these schemas can be provided through Nix.
