From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to package `.deb` or `.rpm`
Date: Fri, 26 Aug 2022 12:25:28 +0000
Message-ID: <188392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188392
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some software releases only provide a `.deb` file as Linux support.
It is not obvious from the manual how to use that with `nixpkgs`.

### Steps to reproduce

Example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/bitwarden/default.nix

This appears so mechanical that it may as well have a convenience wrapper, but documenting it would be a first step.

## Technical details

Add a section in the languages and frameworks chapter with all requirements to make a `.deb` run under Nix or NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188392
