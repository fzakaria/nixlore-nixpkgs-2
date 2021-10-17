From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nicotine-plus: No GSettings schemas are installed on the system
Date: Sun, 17 Oct 2021 17:10:28 +0000
Message-ID: <142014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142014
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever I open a file chooser dialog in Nicotine+, it crashes with this error:
```
(org.nicotine_plus.Nicotine:567058): GLib-GIO-ERROR **: 18:59:22.961: No GSettings schemas are installed on the system
fish: Job 1, 'nicotine-plus' terminated by signal SIGTRAP (Trace or breakpoint trap)
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. An X environment without a DE
2. Install and run `nixpkgs.nicotine-plus`
3. Open a file dialog

### Additional context

I saw a similar issue on Chromium: #26560

Maintainers (thanks!): @ehmry @klntsky

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.68, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319271.31ffc50c571"`
 - channels(ao): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142014
