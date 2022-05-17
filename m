From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack crashes at start or intermittently - Wayland/XWayland
Date: Tue, 17 May 2022 12:08:46 +0000
Message-ID: <173385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173385
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Slack desktop application crashes randomly, usually after an incoming message with mention/notification.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Slack
2. Use Slack
3. Random crash

### Expected behavior

Slack should not crash.

### Additional context

Running under Wayland/Sway. When Slack is started with native Wayland it crashes immediately in about 2/3 cases with a segfault. If it survives the start, it crashes later randomly (in minutes, even hours) *without* a segfault.

When forced to run under XWayland, it never crashes on startup but crashes later randomly as above also *without* a segfault or any other indication of a problem. There's just a json about the last received message.

### Notify maintainers 
@mmahut
@maxeaubrey


### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2-xanmod1, NixOS, 22.05 (Quokka), 22.05pre378063.1d7db1b9e4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(user): `"home-manager, nixos"`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173385
