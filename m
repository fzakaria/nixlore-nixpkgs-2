From: "lorenzomormina" <lorenzomormina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mistake in cinnamon.nix
Date: Sun, 13 Nov 2022 20:42:50 +0000
Message-ID: <201078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201078
X-GitHub-Login: lorenzomormina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The file cinnamon.nix
https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/x11/desktop-managers/cinnamon.nix

has a mistake at line 208 (xed). It should be xed-editor because xed is "Intel X86 Encoder Decoder (Intel XED)"

### Notify maintainers
@mkg20001 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.05 (Quokka), 22.05.4093.cb8d3fe07d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201078
