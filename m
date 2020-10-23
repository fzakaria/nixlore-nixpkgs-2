From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pidgin crashing with Pango error on URL mouseover in conversation history
Date: Fri, 23 Oct 2020 12:17:08 +0000
Message-ID: <101458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101458
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the [upstream ticket](https://developer.pidgin.im/ticket/17434) for details.
See the [fix in pango](https://gitlab.gnome.org/GNOME/pango/-/merge_requests/214).

Seems like the solution is to bump `pango` to from `1.45.3` to `1.45.5`. I can confirm that the specific patch in `pango` does fix `pidgin`.

@rnhmjoj any chance you might volunteer to do this version bump?

ping @lunasspecto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101458
