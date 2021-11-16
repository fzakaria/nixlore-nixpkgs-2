From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use buildDotnetModule for .NET packages
Date: Tue, 16 Nov 2021 15:33:52 +0000
Message-ID: <146257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146257
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages using `fetchNuGet` in `deps.nix` could benefit from using `buildDotnetModule`.

- [x] pkgs/applications/blockchains/btcpayserver - https://github.com/NixOS/nixpkgs/pull/142218
- [x] pkgs/applications/blockchains/nbxplorer - https://github.com/NixOS/nixpkgs/pull/142218
- [X] pkgs/applications/blockchains/wasabibackend - https://github.com/NixOS/nixpkgs/pull/152843
- [x] pkgs/applications/misc/ArchiSteamFarm - https://github.com/NixOS/nixpkgs/pull/145542
- [x] pkgs/development/compilers/roslyn - https://github.com/NixOS/nixpkgs/pull/202765
- [x] pkgs/development/dotnet-modules/python-language-server - https://github.com/NixOS/nixpkgs/pull/144165
- [ ] ~~pkgs/development/tools/build-managers/msbuild~~ 
- [x] pkgs/development/tools/continuous-integration/github-runner - https://github.com/NixOS/nixpkgs/pull/218455
- [x] pkgs/development/tools/misc/netcoredbg - https://github.com/NixOS/nixpkgs/pull/103940
- [x] pkgs/development/tools/omnisharp-roslyn - https://github.com/NixOS/nixpkgs/pull/178004
- [X] pkgs/games/osu-lazer - https://github.com/NixOS/nixpkgs/pull/152260
- [x] pkgs/misc/emulators/ryujinx - https://github.com/NixOS/nixpkgs/pull/139222
- [x] pkgs/servers/jellyfin - https://github.com/NixOS/nixpkgs/pull/144082
- [x] pkgs/servers/jackett - https://github.com/NixOS/nixpkgs/pull/144563
- [x] pkgs/servers/nosql/eventstore - https://github.com/NixOS/nixpkgs/pull/179187
- [x] pkgs/tools/X11/opentabletdriver - https://github.com/NixOS/nixpkgs/pull/146935
- [x] pkgs/tools/backup/discordchatexporter-cli - https://github.com/NixOS/nixpkgs/pull/139222
- [x] pkgs/tools/games/opentracker - https://github.com/NixOS/nixpkgs/pull/142919
- [x] pkgs/tools/misc/depotdownloader - https://github.com/NixOS/nixpkgs/pull/142909

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146257
