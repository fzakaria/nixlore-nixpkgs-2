From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gogs configuration parameters invalid
Date: Thu, 15 Jun 2023 16:35:28 +0000
Message-ID: <237951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237951
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gogs fails to start saying that it can't connect to the database. I'm assuming the problem is related to some changes in the config file syntax seen in https://github.com/gogs/gogs/releases where it says "Removed" on the latest release (0.13.0). These parameters are still in use in this nixpkg.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Gogs

### Expected behavior
The config file should have the correct parameters.

### Screenshots
Output of `sudo journalctl -xeu gogs`.
![immagine](https://github.com/NixOS/nixpkgs/assets/28053717/f8bb5f45-c457-4c29-af47-999596dce44b)

### Notify maintainers

@schneefux

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[gianmarco@nixdiance:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.997.ddf4688dc7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(gianmarco): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237951
