From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Protonvpn-GUI fails to connect
Date: Fri, 25 Jun 2021 15:24:24 +0000
Message-ID: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to connect to the server it fails to launch and produces the error message "shell not found in /etc/shells". I'm using zsh which for some reason is not listed in  /etc/shells

**To Reproduce**
Steps to reproduce the behavior:
1. Install protonvpn-gui and login with your credentials
2. Try to connect to any server
3. Possibly use a different shell than bash as standard

**Expected behavior**
A successfull connection to a free protonvpn server

**Screenshots**
If applicable, add screenshots to help explain your problem.
![Screenshot from 2021-06-25 13-15-27](https://user-images.githubusercontent.com/6331075/123417148-b35ed480-d5b7-11eb-841b-4891b1c90134.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@jtcoolen @jefflabonte @SCOTT-HAMILTON @caugner @offlinehacker

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.05.1153.0ccd0d91361 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(anderscs): `"home-manager, unstable-21.11pre297740.c223fd60072"`
 - channels(root): `"nixos-21.05.1153.0ccd0d91361"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.protonvpn-gui
# a list of nixos modules affected by the problem
module: nixos.protonvpn-gui
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128114
