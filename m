From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Software is broken on master
Date: Fri, 18 Feb 2022 00:34:17 +0000
Message-ID: <160530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160530
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
```console
$ nix run nixpkgs#gnome.gnome-software
00:26:08:0195 GLib-GIO g_app_info_get_name: assertion 'G_IS_APP_INFO (appinfo)' failed
```
This is the default nixpkgs flake, targetting NixOS master. `nix` comes from NixOS 21.11's `pkgs.nixFlakes`

### Expected behavior
It runs

### Additional context
Host is running NixOS 21.11. GNOME Software from that version works

### Notify maintainers
@hedning @jtojnar @dasj19 @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.335820.521e4d7d13b, nixpkgs-git"`
 - channels(afontain): `"nixos-20.09-20.09.4407.1c1f5649bb9, nixpkgs-unstable-22.05pre342949.28d58b97925, nixpkgs-20.09-20.09.4407.1c1f5649bb9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160530
