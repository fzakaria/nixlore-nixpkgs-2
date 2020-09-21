From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ponyc out of date (should be 0.37.0 at least)
Date: Mon, 21 Sep 2020 06:56:13 +0000
Message-ID: <98376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98376
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Previously, `ponyc` was updated automatically, but it has fallen off this track after the project switched to cmake

### Steps to reproduce

N/A

## Technical details

The project now needs to use `cmake` and possibly a few other changes. https://github.com/ponylang/ponyc/blob/master/BUILD.md has the updated build instructions, which include a preconfigure `make libs` piece. I was unable to get cmake to be happy with LLVM for these pieces

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98376
