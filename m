From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: G'Mic missing from Krita
Date: Fri, 11 Mar 2022 04:00:10 +0000
Message-ID: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Krita 5 complains that it cannot find the G'Mic plugin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Krita and the G'Mic plugin by adding `krita` and `gmic-qt-krita` to `environment.systemPackages` in `/etc/nixos/configuration.nix`
2. Launch Krita
3. Create a new image
4. Select the menu item Filter→Start G'MIC-Qt
5. Krita will complain, via a modal dialog, that it cannot load the plugin.
6. Select the menu item Settings→Configure Krita…
7. There should be a "G’Mic plugin" section in the left-hand sidebar, but there is not.

### Expected behavior
For there to be a Krita setting to specify the path to the G'Mic plugin.

### Additional context
The [Krita manual](https://docs.krita.org/en/reference_manual/preferences/g_mic_settings.html) explains the correct behaviour.

### Notify maintainers
@abbradar

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.25, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(aidan): `"nixpkgs-22.05pre355202.b66b39216b1"`
 - channels(root): `"nixos-21.11.336340.2ebb6c1e5ae, home-manager-21.11.tar.gz"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163645
