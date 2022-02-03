From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Thu, 03 Feb 2022 16:46:19 +0000
Message-ID: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I open (C-l) a url, nyxt hangs and this message is printed in the console:
```console
** (nyxt:401949): ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
<WARN> [00:27:46] Warning: Error on GTK thread: The value
                       :INVALID-CODE-OBJECT-AT-PC
                     is not of type
                       FUNCTION
```
If I disable sandbox through `export WEBKIT_FORCE_SANDBOX=0`, no error occurs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open nyxt
2. open a url, e.g. https://bing.com

### Notify maintainers
@nlewo

### Metadata
```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158005
