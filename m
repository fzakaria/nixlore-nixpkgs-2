From: "bastomiadi" <bastomiadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant install vscode 1.65
Date: Tue, 08 Mar 2022 05:04:05 +0000
Message-ID: <163259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163259
X-GitHub-Login: bastomiadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Error when install vscode

### Steps To Reproduce
Steps to reproduce the behavior:
1. add vscode in : /etc/nixos/configuration.nix
2. then run : sudo nixos-rebuild switch

### Expected behavior
Can install vscode 1.65

### Screenshots
building '/nix/store/6nhb2566lbk9fbh0wyp2cdy5x4wpxn7b-VSCode_1.65.0_linux-x64.tar.gz.drv'...

trying https://update.code.visualstudio.com/1.65.0/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0    396      0 --:--:-- --:--:-- --:--:--   397
  2  104M    2 2240k    0     0   9902      0  3:04:25  0:03:51  3:00:34     0
curl: (56) OpenSSL SSL_read: Connection reset by peer, errno 104
error: cannot download VSCode_1.65.0_linux-x64.tar.gz from any mirror
builder for '/nix/store/6nhb2566lbk9fbh0wyp2cdy5x4wpxn7b-VSCode_1.65.0_linux-x64.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/07np3wvn9fxscri4mzrfd50hvwaalmbf-vscode-1.65.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kcjbzc483bva0q1isbh7gakxipwd396s-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ba15f8929m2ciypnc7rjnvmqa7f208bq-nixos-system-nugrohoeku-21.11.336340.2ebb6c1e5ae.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ba15f8929m2ciypnc7rjnvmqa7f208bq-nixos-system-nugrohoeku-21.11.336340.2ebb6c1e5ae.drv' failed

### Notify maintainers

### Metadata
bastomi@nugrohoeku:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336340.2ebb6c1e5ae"`
 - channels(bastomi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163259
