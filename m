From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `git gui` no longer available in 22.05
Date: Tue, 18 Oct 2022 07:09:51 +0000
Message-ID: <196548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196548
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `git gui` command seems to be unavailable with recent versions of `gitFull`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `gitFull`
2. Run `git gui`

### Expected behavior
`git gui` should launch the Git GUI.

### Additional context
The command is now available as `git citool`, for unknown reasons. The application identifies itself as "Git Gui" and "git-gui". It also seems to require installing the `tk` package separately.

(If someone knows another Git GUI which has the killer feature of being able to stage individual lines and chunks I'd be happy to switch.)

### Notify maintainers
@figsoda

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3688.1935dd8fdab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196548
