From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: meeting recordings have no sound
Date: Fri, 17 Jul 2020 11:45:49 +0000
Message-ID: <93341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93341
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Zoom-us recordings have no sound, tested on three different NixOS machines, other non-NixOS Linux machines work well.

**To Reproduce**
Steps to reproduce the behavior:
1. Open `zoom-us`.
2. Start a meeting.
3. Have someone record it.
4. Wait for conversion to finish.
5. Play it → no sound.
6. Verify with `ffmpeg -i zoom_0.mp4` → no sound stream.
7. Also, `audio_only.m4a` file is just 292 **bytes**.

**Expected behavior**
To have sound stream muxed into the resulting `mp4` file.

**Screenshots**
n/a

**Additional context**
n/a

**Notify maintainers**
@danbst @tadfisher @doronbehar

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2506.68c599acd58 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(m): `""`
 - channels(root): `"nixos-20.03.2506.68c599acd58"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: pkgs.zoom-us
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93341
