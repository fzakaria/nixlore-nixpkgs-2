From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild offline
Date: Tue, 21 Dec 2021 11:29:29 +0000
Message-ID: <151548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151548
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
There are a lot of issues around building nix derivations in offline mode, when no dependencies need to be fetched: https://github.com/NixOS/nix/issues/1985 https://github.com/NixOS/nix/issues/2715 https://github.com/NixOS/nix/issues/1195.

As far as I can tell, all the fixes are only concerned with `nix-build` and `nix build`. None of them seem to mention `nixos-rebuild`, so I'm opening this issue.

**Describe the solution you'd like**
If the internet connection fails, but none is actually needed, then the build should not fail.

**Describe alternatives you've considered**
A `nixos-rebuild --offline` flag

**Additional context**
Workaround: `nixos-rebuild switch --option substitute false` [source](https://discourse.nixos.org/t/rebuild-nixos-offline/3679/4?u=piegames)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151548
