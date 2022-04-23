From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libretro dosbox fails to build on unstable
Date: Sat, 23 Apr 2022 22:48:36 +0000
Message-ID: <170024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170024
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on nixpkgs git sha `875b41570c41386017d787caefedc008ddb6e31b` (I've not bisected it more closely)
2. Have this config in your nixos config somewhere:
   ```nix
   environment.systemPackages = with pkgs; [retroarchFull]
   ```
3. `nixos-rebuild build`

### Expected behavior
For the build to be successful.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
`nix log /nix/store/arskaab9sggpqc5jfh5jvwinm0znhhag-libretro-dosbox-unstable-2022-04-08.drv`:
https://paste.sr.ht/~x10an14/451f1df94f5fc9a63d6412e14cfe48916002b9f6

### Notify maintainers

@thiagokokada @kolbycrouch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170024
