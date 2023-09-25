From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.dockerTools: missing /tmp
Date: Mon, 25 Sep 2023 01:41:36 +0000
Message-ID: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a FHSUserEnv inside a nix docker container, it fails to start as /tmp is missing by default.
As a fix the docker images could be provided with a  /tmp directory.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a buildNixShellImage
2. Try using a FHSUserEnv
3. `bwrap: Failed to mount tmpfs: No such file or directory`

### Expected behavior
It should not throw an error

### Notify maintainers
@infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257172
