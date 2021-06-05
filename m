From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-terminal does not start
Date: Sat, 05 Jun 2021 17:26:16 +0000
Message-ID: <125823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125823
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I run Gnome Terminal, I get `# Error creating terminal: The name org.gnome.Terminal was not provided by any .service files`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p gnome.gnome-terminal --run "gnome-terminal"`

**Additional context**
I am on Arch Linux and have installed Gnome Terminal via `nix-shell` or home-manager. This may be causing the issue, but I'm not sure.

**Notify maintainers**
@NixOS/gnome 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(piegames): `"nixpkgs-21.05.740.aa576357673, nixpkgs-unstable-21.11pre293818.afdb5675a18"`
 - nixpkgs: `/home/piegames/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125823
