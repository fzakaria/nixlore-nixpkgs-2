From: "zoglesby" <zoglesby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-mozc will run not
Date: Sat, 26 Mar 2022 23:55:48 +0000
Message-ID: <165894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165894
X-GitHub-Login: zoglesby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Emacs mozc looks to only package the mozc.el file, but it requires other binaries to work. Specifically 'mozc_emacs_helper' is required for it to run, as well as the mozc_server. I suppose the server can be installed with ibus-mozc, or fcitx-mozc, etc, but either way I did not find 'mozc_emacs_helper'.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install epkgs.emacs-mozc
2. Configure emacs to require it
3. C-\ and run mozc

### Expected behavior
Japanese input via the Mozc IME should be functional

### Additional context
```
mozc.el: Starting mozc-helper-process...
mozc.el: Failed to start mozc-helper-process.
mozc-helper-process-start: Communication error with the helper process
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev
copying path '/nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(zoglesby): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165894
