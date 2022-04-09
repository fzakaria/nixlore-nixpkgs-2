From: "irishrain" <irishrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediathekview not working on arm
Date: Sat, 09 Apr 2022 20:58:47 +0000
Message-ID: <168050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168050
X-GitHub-Login: irishrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The mediathekview package downloads MediathekView-${version}-linux.tar.gz. This contains the binaries for amd64 architecture, and therefore does not work on arm. The package should use MediathekView-${version}-linux-armhf.tar.gz on arm architecture.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS on arm
2. Install mediathekview package
3. start "mediathek"
4. There will be an error message about the wrong architecture

### Expected behavior
Mediathekview should work on arm

### Notify maintainers
@moredread

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168050
