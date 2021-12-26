From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediathekview: libnotify missing?
Date: Sun, 26 Dec 2021 17:34:38 +0000
Message-ID: <152257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152257
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running mediathekview produces the following error:

```
...
. failed to initialize libNotify
java.lang.UnsatisfiedLinkError: Unable to load library 'libnotify.so.4':
libnotify.so.4: cannot open shared object file: No such file or directory
libnotify.so.4: cannot open shared object file: No such file or directory
...
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.80, NixOS, 21.05.4349.09650059d7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, lorri, mozilla-overlay, nixos-21.11.334797.6979c0e49bb, nixos-hardware, nixos-unstable-22.05pre340324.eac07edbd20, nixpkgs-21.11.334797.6979c0e49bb, nur"`
 - channels(addy): `"home-manager-21.11, lorri, mozilla-overlay, nixos-21.11.334797.6979c0e49bb, nixos-hardware, nixos-unstable-22.05pre340324.eac07edbd20, nixpkgs-21.11.334797.6979c0e49bb, nur"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152257
