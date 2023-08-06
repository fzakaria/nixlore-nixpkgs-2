From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kind of strange that autorandr is not configured to run on startup
Date: Sun, 06 Aug 2023 02:36:44 +0000
Message-ID: <247434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247434
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As far as I can tell, when the autorandr service is enabled, all that happens is that
a) the udev rules come into effect
b) a systemdone shot that is triggered by the sleep target is activated.

It seems strange to me that nothing is done to make sure autorandr is also executed at startup of the graphical session perhaps?

This is what home manager does:

https://github.com/nix-community/home-manager/blob/0a014a729cdd54d9919ff36b714d047909d7a4c8/modules/services/autorandr.nix#L39


@alexnortung
@coroa 
@globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247434
