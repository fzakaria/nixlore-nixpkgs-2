From: "Poikilos" <Poikilos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The repo URL is missing for jwm-settings-manager
Date: Wed, 13 Oct 2021 12:47:51 +0000
Message-ID: <141493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141493
X-GitHub-Login: Poikilos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo URL is missing for:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix

To fix it, you can fork https://github.com/ZwerG-MaX/jwm-settings-manager (I forked it for preservation but neither of us made changes: https://github.com/poikilos/jwm-settings-manager) then change the GitHub username in the nix file to yours.

I don't have NixOS or have any way to test this. I ran into your nix file while trying to find the maintainer: I asked whether the repo has moved because it is deleted from GitHub. I contacted him via launchpad.net's contact form and I'm awaiting a response (I didn't try an e-mail address found here yet: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=848498).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141493
