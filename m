From: "RinatKurmaev" <RinatKurmaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer doesn't work when busybox is installed
Date: Fri, 04 Sep 2020 19:00:21 +0000
Message-ID: <97148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97148
X-GitHub-Login: RinatKurmaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When busybox is installed - teamviewer cannot starts correctly

**To Reproduce**
Steps to reproduce the behavior:
1. add "services.teamviewer.enable = true;" to configuration.nix
2. add busybox to "environment.systemPackages = with pkgs;"
3. try to launch the teamviewer

**Expected behavior**
Teamviewer gui starts

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/15960422/92276164-27c96980-eef9-11ea-9b24-0337d0233692.png)

**Notify maintainers**

@jagajaga

**Metadata**
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2868.ff6a070b4ef (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2868.ff6a070b4ef"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:teamviewer, busybox
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97148
