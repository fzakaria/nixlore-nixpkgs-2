From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latencytop (on NixOS) fails with `sh: line 1: /bin/mount: No such file or directory`
Date: Thu, 05 May 2022 04:09:54 +0000
Message-ID: <171609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171609
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching `latencytop` on NixOS one gets this error:
```
sh: line 1: /bin/mount: No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p latencytop --command latency`
2. Observe the error message from a NixOS host system.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
![image](https://user-images.githubusercontent.com/3893828/166862336-ec1781be-d562-4ab4-a32a-9bf12f108ff1.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@viric

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[winston@conficker:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337329.fd43ce017d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171609
