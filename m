From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: myq component missing `python-myq` package is just renamed `pymyq`
Date: Tue, 10 Oct 2023 03:05:52 +0000
Message-ID: <260118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260118
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-assistant `myq` component currently declares that it's missing the input `python-myq`

https://github.com/NixOS/nixpkgs/blob/514b109a314498c66dad5c1982423f692253cdd2/pkgs/servers/home-assistant/component-packages.nix#L2774-L2775

However the package actually exists, it's just called `pymyq`. This appears to be the old name of the package, it looks as though it got renamed at some point, although the nixpkgs packge for it wasn't updated for the name change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260118
