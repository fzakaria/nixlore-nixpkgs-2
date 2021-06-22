From: "k4leg" <k4leg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages are not installed via `nixos-install`.
Date: Tue, 22 Jun 2021 22:09:40 +0000
Message-ID: <127839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127839
X-GitHub-Login: k4leg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Packages are not installed via `nixos-install`.

**To Reproduce**
Steps to reproduce the behavior:
1. Boot in LiveCD NixOS KDE Plasma 21.05.1105.6613a30c5e3.
2. Try to install a system with default config, `environment.systemPackages = with pkgs; [ anki (texlive.combine { inherit (texlive) metafont collection-latexrecommended collection-fontsrecommended collection-langcyrillic; }) ];` and `fonts.fonts = [ pkgs.jetbrains-mono ];`.

**Expected behavior**
Installation without errors.

**Additional context**
[Log #1](https://pastebin.com/CYqfcp3A), [log #2](https://pastebin.com/02GGvc4s), [log #3](https://pastebin.com/250sTMdC).

**Notify maintainers**

@oxij @Profpatsch @marsam @veprbl @lovek323 @raskin @jwiegley

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.05.1105.6613a30c5e3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.anki, pkgs.jetbrains-mono, pkgs.texlive.combine
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127839
