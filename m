From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evolution crashes when closing the message compose window
Date: Sat, 16 Apr 2022 16:19:10 +0000
Message-ID: <168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168939
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Evolution crashes with a segmentation fault when I try to close the message compose window. This happens when I try to close it with the Ctrl+W shortcut or when I try to close it over my window manager. Therefore, it is currently not possible to cancel composing a message without Evolution crashing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Evolution
2. Start composing a message (e.g. by composing a new mail message or by creating a reply to a mail message)
3. Close the compose message window
4. Evolution crashes with a segmentation fault

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[netali@erza:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369524.5181d5945ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168939
