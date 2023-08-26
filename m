From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-nox: some desktop files and missing and some do not work
Date: Sat, 26 Aug 2023 23:38:03 +0000
Message-ID: <251682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251682
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On installing emacs-nox, it creates four desktop files:
- emacs.desktop
- emacsclient.desktop
- emacs-mail.desktop
- emacsclient-main.desktop
of which only two are shown in the GNOME shell (emacs.desktop and emacsclient.desktop). Both these desktop files won't launch the emacs app (via terminal).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install emacs-nox
2. Open application menu in your respective desktop
3. Try launching both options

### Expected behavior
If done properly, the expected desktop files should work similar to how Helix's desktop file works - it launches on a select few terminal apps [mentioned here](https://gitlab.gnome.org/GNOME/glib/-/blob/main/gio/gdesktopappinfo.c#L2702-L2713) or the one set by xdg-terminal-exec (not added to NixOS yet, I believe).

### Screenshots
Not applicable

### Additional context
Add any other context about the problem here.

### Notify maintainers
@AndersonTorres
@adisbladis
@Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.05 (Stoat), 23.05.3023.74e5bdc5478e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(ashvith): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251682
