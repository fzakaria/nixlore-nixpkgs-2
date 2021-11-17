From: "Flygrounder" <Flygrounder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mongodb compass crashes when choosing file
Date: Wed, 17 Nov 2021 16:36:55 +0000
Message-ID: <146407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146407
X-GitHub-Login: Flygrounder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to choose identity file, compass crashes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open MongoDB compass
2. Go to New connection -> Fill in connection fields individually -> More options
3. In "SSH tunnel" pick "Use identity file"
4. Click "Select a file"

### Expected behavior
File picker should open

### Additional context
Here is the log:

```
(mongodb-compass:47793): GLib-GIO-ERROR **: 19:27:37.979: No GSettings schemas are installed on the system
```

### Notify maintainers
@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.15, NixOS, 21.05.20211031.f0869b1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/146407
