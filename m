From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop telepathy dependencies from GNOME
Date: Sun, 04 Oct 2020 05:10:10 +0000
Message-ID: <99531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99531
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In gnome-contacts we've already had to disable it because it doesn't build. Also see https://gitlab.gnome.org/GNOME/gnome-build-meta/-/merge_requests/24, which mentions it's runtime optional in gnome-shell.
I really wonder how that would work in NixOS, though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99531
