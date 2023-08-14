From: "noisypine" <noisypine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kate wont open ssh folder
Date: Mon, 14 Aug 2023 13:09:38 +0000
Message-ID: <249116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249116
X-GitHub-Login: noisypine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I open a remote ssh folder in Kate, the folder opens in the sidebar, but its empty

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open remote folder in Kate
2. Select remote folder from Network area in Dolphin file picker
3. Open sidebar projects tab to see name of folder at top but no contents

### Expected behavior
Directory structure should show up in the projects area of sidebar in addition to the folder name

### Additional context
I can open a local folder and the directory shows up as it should, only remote isn't working.
I also tried switching to unstable channel(even though its the same package version) and had the same result

### Notify maintainers
@tteggel

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.2775.720e61ed8de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(user): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249116
