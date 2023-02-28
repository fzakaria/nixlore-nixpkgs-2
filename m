From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] configuration.nix: suggest a command line program
Date: Tue, 28 Feb 2023 16:19:20 +0000
Message-ID: <218830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218830
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding two graphical programs makes a strong assmuption that users will
use a graphical environment.

related: https://github.com/NixOS/nix.dev/pull/334/files#r988695366

making trivial examples is easier with smaller closures.
I don't want people to have to download gigabytes of data in order to use defaults for first steps.

###### Description of changes

add a command line program as an alternative suggestion that is easy to
comment in as a first-steps measure.

the choice of program is almost arbitrary, only with the following constraints:
- useful not only for developers
- small closure size
- non entirely trivial to obtain on conventional systems

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218830
base-commit: a9bf34a2e57e94c8ef1d37eeb7000ed0f18188f5
