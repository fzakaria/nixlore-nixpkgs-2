From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot 3 and Godot 4 share same desktop entry, thus not possible to install both at the same time.
Date: Thu, 01 Jun 2023 12:17:24 +0000
Message-ID: <235384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235384
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is a collision between `/nix/store/jzjhpmy5gwdrjj0qcrvwdnlyc8ixcsdz-godot-4.0.3-stable/share/applications/org.godotengine.Godot.desktop` and `/nix/store/rmycppn8yv8ck2lsrlqbvllbanlzd9mr-godot-3.5.2/share/applications/org.godotengine.Godot.desktop`.

### Steps To Reproduce
Steps to reproduce the behavior:
`environment.systemPackages = with pkgs; [godot godot_4];`

### Expected behavior
Both programs can be installed alongside each other.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@twey @shiryel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22, NixOS, 22.11 (Raccoon), 22.11.20230401.884e3b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/ba8364hi6c1dgsn2w8mn8532zkl4qzkl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235384
