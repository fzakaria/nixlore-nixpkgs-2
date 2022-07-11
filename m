From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gohugo can't start
Date: Mon, 11 Jul 2022 14:13:17 +0000
Message-ID: <181113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181113
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `hugo` tool does not work anymore:
```
$ nix run nixpkgs#hugo server
Error: failed to download modules: binary with name "go" not found
```
(same for a nix shell)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#hugo server`

### Expected behavior

I expect hugo to work directly

### Notify maintainers

@schneefux @Br1ght0ne @Frostman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181113
