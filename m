From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lualatex cannot find Fira Code
Date: Fri, 09 Apr 2021 09:40:21 +0000
Message-ID: <118891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
luaotfload | db : Reload initiated (formats: otf,ttf,ttc); reason: Font "FiraCode" not found.
luaotfload | resolve : sequence of 3 lookups yielded nothing appropriate.

! Package fontspec Error: The font "FiraCode" cannot be found.
```

```
$ fc-list | rg -i "fira code"
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code,Fira Code Light:style=Light,Regular
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code:style=Bold
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code:style=SemiBold
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code Light:style=Retina
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code:style=Medium
/home/rschuetz/.nix-profile/share/fonts/truetype/FiraCode-VF.ttf: Fira Code,Fira Code Light:style=Regular
```

**To Reproduce**
Install the font with `nix-env -iA nixos.fira-code` and use it with `\setmonofont{Fira Code}`.

**Expected behavior**
A clear and concise description of what you expected to happen.

**Notify maintainers**
@eyJhb @veprbl @rycee 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre281538.9e377a6ce42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118891
