From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon workspace switching animation looks really bad
Date: Wed, 01 Dec 2021 20:01:45 +0000
Message-ID: <148185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148185
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating to 21.11, the animation for directly switching between workspaces looks really bad. (I hope this isn't normal behaviour with Pantheon 6?)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS 21.05 w/ Pantheon
2. Test workspace switching
3. Install NixOS 21.11 w/ Pantheon
4. Compare workspace switching

### Expected behavior
Smooth workspace switching like on 21.05.

### Screenshots
Before:
https://cdn.discordapp.com/attachments/869683976133050380/915691427026051072/SimpleScreenRecorder-2021-12-01_20.18.14.webm

After:
https://cdn.discordapp.com/attachments/869683976133050380/915691497913978910/SimpleScreenRecorder-2021-12-01_19.53.22.webm

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NixOS/pantheon 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
↪ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(bt1cn): `"unstable-21.11pre333218.263ef4cc414"`
 - channels(root): `"nixos-21.11.333823.96b4157790f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148185
