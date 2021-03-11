From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.10.1 -> 1.10.2
Date: Thu, 11 Mar 2021 18:02:15 +0000
Message-ID: <115837.r610060502@nixpkgs.nixlore.dev>
In-Reply-To: <115837@nixpkgs.nixlore.dev>
References: <115837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115837#pullrequestreview-610060502
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [ ] All dependencies don't build via ``nix-review``, but the breakage was already on ``master``

```
2 packages marked as broken and skipped:
libsForQt512.discover libsForQt514.discover

1 package failed to build:
pantheon.appcenter

10 packages built:
flatpak flatpak-builder gnome-builder gnome3.gnome-software libsForQt5.discover malcontent-ui pantheon.sideload vala-language-server xdg-desktop-portal xdg-desktop-portal-gtk
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
