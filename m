From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin is missing pgrep and pkill
Date: Sun, 10 Oct 2021 05:01:09 +0000
Message-ID: <141157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141157
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are no `pgrep` and `pkill` available on darwin.
https://github.com/NixOS/nixpkgs/blob/0c416075ae75e17db90c4c48d7394a36a8df824c/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix#L21
They were excluded in https://github.com/NixOS/nixpkgs/pull/103180, but they were probably broken by an SDK update before that.

### Additional context
This is related to the Apple open source distribution being a bit broken.

### Notify maintainers
@matthewbauer, also related to the issues @toonn is hitting with the SDK upgrade.

### Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"darwin, nixpkgs-21.11pre299952.7918dc5148d"`
 - channels(uri): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141157
