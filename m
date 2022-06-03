From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to deal with ATK & AT-SPI merger?
Date: Fri, 03 Jun 2022 21:52:54 +0000
Message-ID: <176156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several accessibility-related projects have been merged into a single repository.

- https://gitlab.gnome.org/GNOME/at-spi2-core/-/merge_requests/78
- https://viruta.org/accessibility-repos-are-now-merged.html
- https://discourse.gnome.org/t/atk-and-at-spi2-atk-merged-into-at-spi2-core/10032
- https://gitlab.gnome.org/GNOME/gnome-build-meta/-/merge_requests/1617

We need to decide how to deal with that before GNOME 43 is released in autumn:

- Create a single package for all the projects and make the old ones aliases.
- Work with upstream to make the projects individually buildable and installable.
- Patch stuff locally.

cc @NixOS/gnome @NixOS/freedesktop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176156
