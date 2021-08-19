From: "TheK0tYaRa" <TheK0tYaRa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kotatogram-desktop segfault on voice message recording start
Date: Thu, 19 Aug 2021 00:22:33 +0000
Message-ID: <134740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134740
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On voice message recording start within first ~0.2 seconds the application crashes with a segfault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run kotatogram-desktop
2. try recording an audio message
3. segfault

### Expected behavior
Voice message being recorded and then sent if the button was left unpressed with a cursor on it

### Screenshots
![image](https://user-images.githubusercontent.com/27967034/129987426-eb52d91e-3cdf-4abc-b28b-82a555b32b90.png)

### Additional context
None

### Notify maintainers
@ilya-fedin 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev
copying path '/nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(thek0tyara): `"home-manager"`
 - channels(root): `"nixos-21.11pre308304.4138cbd913f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: unknown
# a list of nixos modules affected by the problem
module: unknown
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134740
