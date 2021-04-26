From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris has no icons in minimal DE setups
Date: Mon, 26 Apr 2021 09:45:13 +0000
Message-ID: <120708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120708
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When running lutris in a minimal DE such as none+i3, lutris has no icons for its various menus. You need to manually add a theme like `gnome3.adwaita-icon-theme` to your `systemPackages` and even then some are missing.

**To Reproduce**
Steps to reproduce the behavior:
1. Build VM with minimal DE (i.e. just the startx "desktopManager")
2. Run startx in VM
3. Run Lutris from one of the xterms

**Expected behavior**
A clear and concise description of what you expected to happen.

Some form of icon should display by default.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@Chiiruno (ミルク🎶)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120708
