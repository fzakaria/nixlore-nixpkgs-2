From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xournalpp is missing icons
Date: Wed, 11 Jan 2023 10:54:04 +0000
Message-ID: <210182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210182
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some icons from the sidebar are missing.

In the terminal:
```
(xournalpp:14560): Gtk-WARNING **: 11:48:58.377: Error loading theme icon 'window-close' for stock: Icon 'window-close' not present in theme Adwaita

(xournalpp:14560): Gtk-WARNING **: 11:48:58.377: Error loading theme icon 'go-up' for stock: Icon 'go-up' not present in theme Adwaita

(xournalpp:14560): Gtk-WARNING **: 11:48:58.377: Error loading theme icon 'go-down' for stock: Icon 'go-down' not present in theme Adwaita

(xournalpp:14560): Gtk-WARNING **: 11:48:58.377: Error loading theme icon 'edit-copy' for stock: Icon 'edit-copy' not present in theme Adwaita

(xournalpp:14560): Gtk-WARNING **: 11:48:58.377: Error loading theme icon 'edit-delete' for stock: Icon 'edit-delete' not present in theme Adwaita
```
### Screenshots
![image](https://user-images.githubusercontent.com/24614168/211787150-b64f511e-0a3d-4aab-abe9-5eeb738a305f.png)
![image](https://user-images.githubusercontent.com/24614168/211787243-793defb9-f9ba-4c3d-bdb9-e48bc2511bd5.png)

### Notify maintainers
 @andrew-d @sikmir @alyaeanyx

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230105.a518c77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(quantmint): `""`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210182
