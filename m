From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qpwgraph: UI missing top toolbar
Date: Thu, 05 Oct 2023 07:54:50 +0000
Message-ID: <259134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259134
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The UI doesn't properly appear when running the package. UI is missing the main toolbars at the top.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the package

### Screenshots
![Screenshot from 2023-10-05 00-50-20](https://github.com/NixOS/nixpkgs/assets/57690587/886ee4fc-d9aa-40ce-b88f-5f495cb6670a)

### Additional context
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.

### Notify maintainers
@kanashimia @exi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.05 (Stoat), 23.05.4065.3b79cc4bcd9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259134
