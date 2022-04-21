From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica: Could not initialize GLX
Date: Thu, 21 Apr 2022 19:59:39 +0000
Message-ID: <169630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169630
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Mathematica 
Qt issued a fatal error: Could not initialize GLX

Qt tried to load plugins from:
/nix/store/6sc5h4ggqzksnbvcddxfkaclv2k21y99-mathematica-13.0.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/6sc5h4ggqzksnbvcddxfkaclv2k21y99-mathematica-13.0.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/6sc5h4ggqzksnbvcddxfkaclv2k21y99-mathematica-13.0.1/libexec/Mathematica
/nix/store/6sc5h4ggqzksnbvcddxfkaclv2k21y99-mathematica-13.0.1/libexec/Mathematica/Executables/.Mathematica-wrapped: line 138: 18364 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```
### Steps To Reproduce
Open Mathematica
### Notify maintainers
 @herberteuler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2-zen3, NixOS, 22.05 (Quokka), 22.05.git.fc696dbcf8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169630
