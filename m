From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Byobu doesn't work
Date: Sat, 24 Jul 2021 15:26:49 +0000
Message-ID: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run `byobu`, it does nothing and returns exit code 0.

### Steps To Reproduce

I installed byobu by placing:

```
 environment.systemPackages = with pkgs; [
      ...
      byobu tmux screen coreutils-prefixed
      ...
  ];
```

in `/etc/nixos/configuration.nix` and then running `sudo nixos-rebuild switch`.

I then ran `byobu`. I expected byobu to open, but instead, the command simply returned with exit code 0.

### Maintainers (of package byobu)

@qknight 
@berbiche 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.50, NixOS, 21.05.1590.63ee5cd99a2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(jay): `"home-manager, nixpkgs-21.11pre303315.16105403bdd"`
 - nixpkgs: `/home/jay/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131353
