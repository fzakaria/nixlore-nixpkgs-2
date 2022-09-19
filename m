From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HandBrake: missing GStreamer dependency library when previewing an encode
Date: Mon, 19 Sep 2022 15:05:22 +0000
Message-ID: <191934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191934
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Was re-encoding some video in HandBrake, tried to preview a segment, HandBrake errored with a missing GStreamer dependency error and could not show preview

### Steps To Reproduce
Steps to reproduce the behavior:
1. Pick an mkv file
2. Try to re-encode to an m4v file
3. Preview first
4. Observe bug

### Expected behavior
The preview window to show

### Screenshots

### Additional context

### Notify maintainers

@peterhoeg @Anton-Latukha

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.19, NixOS, 22.05 (Quokka), 22.05.3065.178fea1414a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(pmarreck): `""`
 - channels(root): `"nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191934
