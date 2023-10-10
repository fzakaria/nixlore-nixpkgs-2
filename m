From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-session not fully systemd managed
Date: Tue, 10 Oct 2023 03:16:23 +0000
Message-ID: <228946.c1754273112@nixpkgs.nixlore.dev>
In-Reply-To: <228946@nixpkgs.nixlore.dev>
References: <228946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228946#issuecomment-1754273112
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flashback should be systemd managed now.

Budgie [will probably fork gnome-session](https://github.com/BuddiesOfBudgie/budgie-session) (this might also helps if ["remove x11 session code"](https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/99) is happening before Budgie 11 I imagine).

---

I filed https://github.com/BuddiesOfBudgie/budgie-desktop/issues/505

Misc notes on budgie-session:

- It disables systemd support by default so it does not install gnome-session-ctl / budgie-session-ctl
- [The test](https://github.com/NixOS/nixpkgs/blob/5dd94ac2d7d685497611bb7d00bb149d525216a3/nixos/tests/budgie.nix#L43) will need to updated to budgie-session-binary
