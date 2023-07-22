From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa broke rendering in Chromium/Chrome/Electron
Date: Sat, 22 Jul 2023 00:37:25 +0000
Message-ID: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up, Nixpkgs unstable *and* 23.05 got itself into a https://bugzilla.redhat.com/show_bug.cgi?id=2193335 situation.

Therefore, you may experience garbled fonts in your program, to solve this, you can follow the instructions in https://discussion.fedoraproject.org/t/chromium-based-browsers-display-garbled-web-pages-after-mesa-is-updated/83438 option A) or option B).

Option C) is also possible, though, I do not advise it as Flatpak bypasses classical Nix semantics.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244742
