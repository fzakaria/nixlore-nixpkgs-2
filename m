From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares Installer: uploaded log pastes are truncated
Date: Fri, 03 Mar 2023 09:27:54 +0000
Message-ID: <219326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219326
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Logs pasted to https://termbin.com are incomplete, most probably because besaid paste service has a certain size limit.
Errors usually happen in the end, so the pasted log is useless as it does not contain the relevant bits.

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot https://channels.nixos.org/nixos-22.11/latest-nixos-gnome-aarch64-linux.iso
2. run into any failure during install
3. agree to paste the install log to the web
4. get a link to it, e.g. https://termbin.com/m946k

Last three lines from that link to illustrate:
```
  /nix/store/ri0f2k1aqp46ddf6x10cbf2xrvzq0y0a-ed-1.18
  /nix/store/ri6x31kpn0giiifx4i9vwbaly0ajw88j-cryptsetup-2.5.0
  /nix/sto
```

### Expected behavior
Pasted logs should be complete.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219326
