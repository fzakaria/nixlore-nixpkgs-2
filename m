From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet 3.1 is EOL
Date: Wed, 23 Nov 2022 18:43:44 +0000
Message-ID: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since December 13, .NET 3.1 is unsupported, as per https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core

We should work on updating packages that make use of it, and deprecating this dotnet version


### Steps to reproduce

See https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core

### Replacing packages using `dotnet-sdk_3`

- [x] ./pkgs/applications/blockchains/wasabibackend/default.nix - https://github.com/NixOS/nixpkgs/pull/209429
- [x] ./pkgs/tools/games/opentracker/default.nix - https://github.com/NixOS/nixpkgs/pull/209427
- [x] ./pkgs/servers/web-apps/baget/default.nix - https://github.com/NixOS/nixpkgs/pull/222006
- [x] ./pkgs/development/tools/azure-functions-core-tools/default.nix - https://github.com/NixOS/nixpkgs/pull/209593
- [x] ./pkgs/development/compilers/inklecate/default.nix - https://github.com/NixOS/nixpkgs/pull/208554
- [x] ./pkgs/development/dotnet-modules/python-language-server/default.nix - https://github.com/NixOS/nixpkgs/pull/209586
- [x] ./pkgs/applications/editors/vscode/extensions/ms-vsliveshare-vsliveshare/default.nix - https://github.com/NixOS/nixpkgs/pull/220704

cc @IvarWithoutBones @GGG-KILLER

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202572
