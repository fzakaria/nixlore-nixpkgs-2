From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: context connection failed
Date: Fri, 24 Feb 2023 05:53:18 +0000
Message-ID: <217972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217972
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The program crashes. Maybe because i don't use PipeWire. Probably upstream has to make this situation better.

### Steps To Reproduce
Steps to reproduce the behavior:

```
[davidak@gaming:~/code/nixpkgs]$ nix run nixpkgs#easyeffects

(easyeffects:1152952): easyeffects-ERROR **: 06:48:57.879: 	pipe_manager.cpp:1457	context connection failed
Trace/breakpoint trap (core dumped)
```

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f channel:nixos-unstable easyeffects

(easyeffects:1156381): easyeffects-ERROR **: 06:50:05.931: 	pipe_manager.cpp:1457	context connection failed
Trace/breakpoint trap (core dumped)
```


### Expected behavior
Error message instead of crash.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jtojnar

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217972
