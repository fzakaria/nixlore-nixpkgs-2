From: "rudolfvesely" <rudolfvesely@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] serial-unit-testing: init at 0.2.4
Date: Sun, 24 Sep 2023 12:43:31 +0000
Message-ID: <257083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257083
X-GitHub-Login: rudolfvesely
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package "serial-unit-testing" is a cross-platform cli application and rust library. Using serial unit testing communication and testing with any serial port device can be done and most important automated. Release notes: https://github.com/markatk/serial-unit-testing/blob/v0.2.4/CHANGELOG.md

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable
  - Compiled and run against a serial port - fully functional.
  - Unit tests require an accessible serial port and therefore skipped by: `doCheck = false;`
- [x] Tested compilation of all packages that depend on this change:
  - No dependencies except what is in `nativeBuildInputs` and `buildInputs`
- [x] Tested basic functionality of all binary files: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257083
base-commit: 8607577e2f579e3818027180c028e32304e24b98
