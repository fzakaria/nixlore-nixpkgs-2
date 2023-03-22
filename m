From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: add support for args with spaces in makeWrapperArgs
Date: Wed, 22 Mar 2023 08:17:15 +0000
Message-ID: <218991.c1479085304@nixpkgs.nixlore.dev>
In-Reply-To: <218991@nixpkgs.nixlore.dev>
References: <218991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218991#issuecomment-1479085304
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218991` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- baget

  29 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- denaro
- depotdownloader
- discordchatexporter-cli
- eventstore
- formula
- galaxy-buds-client
- inklecate
- jackett
- jellyfin
- marksman
- msbuild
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
- wasabibackend
- xivlauncher

--------

Result of `nixpkgs-review pr 218991` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- msbuild

  10 packages failed to build:

- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- formula
- jackett
- jellyfin
- marksman
- nbxplorer
- netcoredbg
- omnisharp-roslyn

The failing packages fail due to #217587, not because of this PR.
