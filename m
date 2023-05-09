From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetSource: remove mono from build closure
Date: Tue, 09 May 2023 21:22:27 +0000
Message-ID: <229851.c1540910052@nixpkgs.nixlore.dev>
In-Reply-To: <229851@nixpkgs.nixlore.dev>
References: <229851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229851#issuecomment-1540910052
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 229851` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  2 packages failed to build:

- jackett
- msbuild

  31 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- audiobookshelf
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- denaro
- depotdownloader
- discordchatexporter-cli
- eventstore
- formula
- galaxy-buds-client
- github-runner
- inklecate
- jellyfin
- marksman
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- ps3-disc-dumper
- roslyn
- ryujinx
- scarab
- space-station-14-launcher
- tone
- wasabibackend
- xivlauncher

---

The build failures on master seem to have been resolved, jackett and msbuild failures still seem unrelated
