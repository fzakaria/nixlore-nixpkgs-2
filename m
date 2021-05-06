From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combined.scheme-full: texlive-aalok-0.2': No such file or directory
Date: Thu, 06 May 2021 06:17:54 +0000
Message-ID: <121885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121885
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On unstable, the package `texlive.combined.scheme-full` cannot be installed. If fails with 

`error: getting attributes of path '/nix/store/xd1jx5x3835wz17y8rh6qx2vm92x73i1-texlive-aalok-0.2': No such file or directory`

**To Reproduce**
Steps to reproduce the behavior:
```
environment.systemPackages = with pkgs; [
    texlive.combined.scheme-full
];
```
`sudo nixos-rebuild --upgrade test`


**Additional context**
I worked before the upgrade.

**Notify maintainers**
@vcunat  @jwiegley

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 21.05pre285574.8e4fe32876c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre287001.39e6bf76474"`
 - channels(mschneider): `"home-manager"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121885
