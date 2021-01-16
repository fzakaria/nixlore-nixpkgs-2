From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a generic Wayland session wrapper script for login managers
Date: Sat, 16 Jan 2021 16:15:49 +0000
Message-ID: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To properly initialize graphical sessions we'd need something like the `xsession-wrapper` for Wayland. Ideally we'd just modify that script by inserting X11/Wayland specific parts via conditionals (so that we have a generic abstraction that can be used for both X11 and Wayland).

The current `xsession-wrapper` script can be found here: [nixos/modules/services/x11/display-managers/default.nix#L31](https://github.com/NixOS/nixpkgs/blob/755ba171c7ed60031481d1c30b1daf0389a68317/nixos/modules/services/x11/display-managers/default.nix#L31)

Note: I'm simply opening this as a tracking issue because this was already requested multiple times. If someone would be interested in working on this that'd be very welcome (I'm not using a graphical login/display manager so it's unfortunately unlikely that I'll find time to work on this. I'll try my best to answer questions and review PRs though.).

cc #57602 and #109542

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109546
