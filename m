From: "syboxez" <syboxez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch on unstable/master. CA cert error
Date: Thu, 08 Jun 2023 02:12:05 +0000
Message-ID: <236561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236561
X-GitHub-Login: syboxez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to launch with the error message: `error: Peer certificate cannot be authenticated with given CA certificates`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Steam

Also tested moving ~/.local/share/Steam and launching fresh, and I get the same error logged to my terminal, but with a blank logon screen instead of crashing outright.

### Expected behavior
I expect Steam to launch normally.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/12841859/4b1250c6-d534-487d-b5dd-dbb8950cab4c)

### Additional context
Not sure if relevant, but also repeatedly get ```dirname: /home/syboxez/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by dirname)```
### Notify maintainers
@jagajaga  @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5-xanmod1, NixOS, 23.11 (Tapir), 23.11pre492103.4729ffac6fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236561
