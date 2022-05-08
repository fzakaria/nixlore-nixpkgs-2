From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webview app display nothing
Date: Sun, 08 May 2022 02:02:08 +0000
Message-ID: <172013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172013
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Open `anki-bin`, I can't see anything, and other GUI use webview like [quake](https://github.com/Eliot00/quake/tree/gui-basic/quake_gui) also can't display

### Steps To Reproduce
Steps to reproduce the behavior:
1. open anki-bin

or
1. clone this [repo](https://github.com/Eliot00/quake/tree/gui-basic) and checkout gui-basic branch
2. `cd nix-config && nix develop`
3. run `cargo run --package quake_gui`

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots

![图片](https://user-images.githubusercontent.com/18375468/167278439-e0cb4db7-b7c7-4af0-bd98-dde4e93ef4d8.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(elliot): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172013
