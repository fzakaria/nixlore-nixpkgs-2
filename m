From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aspell: Built without curses support
Date: Mon, 21 Feb 2022 09:45:36 +0000
Message-ID: <161203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161203
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The aspell package is built without curses support

### Steps To Reproduce
`aspell -c some_file.txt` doesn’t use bold to mark misspellt logs.

Also, the build logs on hydra say
```
checking for working curses library... not found
```

### Expected behavior
Bold **tpyos**

### Notify maintainers
No maintainers for `aspell`.

I might try to fix that myself (probably just a matter of passing the right library to the build)

### Metadata
```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335665.0f316e4d72d"`
 - channels(jojo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161203
