From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet 5 is EOL
Date: Sun, 15 May 2022 08:58:07 +0000
Message-ID: <173115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173115
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since May 10, .NET 5.0 is EOL (End Of Life), and should not be used.
Should it be marked as EOF similar to dotnet 2.2 and 3.0?

### Steps to reproduce

See https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core

## Replacing packages using `dotnet-sdk_5`

All packages using dotnet 5.0 should be updated to use a newer, supported version.
These packages still need updating:

- [x] pkgs/servers/nosql/eventstore/default.nix - https://github.com/NixOS/nixpkgs/pull/202571
- [x] pkgs/applications/science/logic/formula/default.nix - https://github.com/NixOS/nixpkgs/pull/178481#pullrequestreview-1019321122
- [x] pkgs/applications/blockchains/wasabiwallet/default.nix - https://github.com/NixOS/nixpkgs/pull/202582
- [x] pkgs/development/tools/build-managers/msbuild/default.nix - https://github.com/NixOS/nixpkgs/pull/202751
- [x] pkgs/development/compilers/roslyn/default.nix - https://github.com/NixOS/nixpkgs/pull/202765

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173115
