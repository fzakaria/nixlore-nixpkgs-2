From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinny v2.2.3 Is Producing A White Screen
Date: Sun, 22 Jan 2023 09:49:58 +0000
Message-ID: <212064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212064
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cinny is producing a white screen, when inspecting the window, I can actually see that it's actually rendered because `ctrl+a` followed by `ctrl+c` actually copied the elements of the window like the username and password fields.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install cinny-desktop
2. Open Cinny

### Expected behavior
Not having a whitescreen

### Additional context
Produces a line that says `GStreamer element appsink not found. Please install it`

### Notify maintainers
@aveltras 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4389.97e88a936cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(notroot): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212064
