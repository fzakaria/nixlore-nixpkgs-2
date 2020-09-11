From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error on openvpn server
Date: Fri, 11 Sep 2020 09:48:01 +0000
Message-ID: <97750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97750
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
error: --- TypeError -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (16:18) in file: /nix/store/ns5yr8m9fqxp44pqz82mbl6z14x0w1d9-source/nixos/modules/services/networking/openvpn.nix

    15|
    16|       upScript = ''
      |                  ^
    17|         #! /bin/sh

cannot coerce a list to a string
(use '--show-trace' to show detailed location information)
```

**Metadata**

There's my `flake.lock`: https://gist.github.com/suhr/ec7c479fcd0cf25171ab3949afb732ec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97750
