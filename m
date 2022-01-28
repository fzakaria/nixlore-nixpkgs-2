From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix` >= 2.6.0 will not build on darwin systems
Date: Fri, 28 Jan 2022 22:20:55 +0000
Message-ID: <157201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157201
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title says.  Build log attached.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix build "nixpkgs#nixUnstable"` on an `aarch64-darwin` machine.

### Expected behavior
The package should build.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
See attached build log.

[nixUnstable-build-failure.log](https://github.com/NixOS/nixpkgs/files/7962122/nixUnstable-build-failure.log)
### Notify maintainers

@edolstra 
@NixOS/darwin-maintainers 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(matthew): `"darwin, home-manager, nixpkgs-21.11pre330079.bf346b557b7"`
 - channels(root): `"home-manager, nixpkgs-21.11pre328902.2606cb0fc24"`
 - nixpkgs: `/nix/store/08yiicpdx3y7j6b6g6p1ghipllxbrcy2-pnwyi8fcq1v0b9i4905b3yxkaw29dmly-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157201
