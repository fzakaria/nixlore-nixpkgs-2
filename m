From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-wayland: attribute 'gtk3' missing
Date: Sat, 09 Oct 2021 09:59:20 +0000
Message-ID: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gtk3 attribute is missing in firefox-wayland 

### Steps To Reproduce
Steps to reproduce the behavior:
1. install home-manager
2. switch to firefox-wayland
```nix
        programs.firefox = {
                enable = true;
                package = pkgs.firefox-wayland;
        };
```
3. run `home-manager switch`

### Expected behavior
Should be installed ;)

### Screenshots
```
attribute 'gtk3' missing, at /nix/store/mvlwybz40cl0awgrqkf5x5bddlqpcgdp-nixos-21.11pre321644.5e2018f7b38/nixos/pkgs/applications/networking/browsers/firefox/wrapper.nix:193:23
```

### Notify maintainers
 hope one of this is the maintainer: @eelco @lovesegfault @hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev
copying path '/nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre321644.5e2018f7b38"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


---

My first issue here ... be kind

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141088
