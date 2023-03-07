From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Module request: emptty
Date: Tue, 07 Mar 2023 17:58:31 +0000
Message-ID: <220022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220022
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Provide a nixOS module for the emptty display manager. Available options are documented in [the readme.](https://github.com/tvrzna/emptty#etcempttyconf)

I would like to do this myself, however I've never made a PR for a module into nixpkgs before. I have a few questions:
1. emptty recommends the use of logrotate. I've never seen a nixos module invoke logrotate itself. Should I set ``services.logrotate`` to rotate emptty logs if the user sets ``services.xserver.displayManager.emptty.enable``? Or should I leave it to the user to also enable logrotate?
2. emptty can use a per-user config file. Is that possible to handle in the nixOS module, or should I leave that to a potential home-manager module? Or even patch the program to read from a different location?
3. Any general recommendations or style rules for how options should be formatted? I'm planning on just imitating the layout of the sddm module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220022
