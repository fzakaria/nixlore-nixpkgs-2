From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam-fhs fails to build
Date: Sun, 20 Jun 2021 07:46:59 +0000
Message-ID: <127530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127530
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Build failure when steam is enabled.

**To Reproduce**
Steps to reproduce the behavior:
1. `programs.steam.enable = true;` on latest master
2. rebuild

**Expected behavior**
Works

**Screenshots**
```
error: builder for '/nix/store/v8wcwhbq6jwl7nr21m54w92k4k1nj3ng-steam-fhs.drv' failed with exit code 1;
       last 3 log lines:
       > cp: cannot stat '/nix/store/xbybl4fw4abwmw3dqb3fzz3ahbyinrip-steam-usr-target/share/alsa/topology': No such file or directory
       > cp: cannot stat '/nix/store/xbybl4fw4abwmw3dqb3fzz3ahbyinrip-steam-usr-target/share/alsa/ucm': No such file or directory
       > cp: cannot stat '/nix/store/xbybl4fw4abwmw3dqb3fzz3ahbyinrip-steam-usr-target/share/alsa/ucm2': No such file or directory
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- steam
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127530
