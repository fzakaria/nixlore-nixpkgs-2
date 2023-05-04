From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetSource: remove mono from build closure
Date: Thu, 04 May 2023 08:40:54 +0000
Message-ID: <229851.c1534315907@nixpkgs.nixlore.dev>
In-Reply-To: <229851@nixpkgs.nixlore.dev>
References: <229851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229851#issuecomment-1534315907
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- audiobookshelf
- github-runner
- jackett
- msbuild
- tone

  27 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- boogie
- btcpayserver
- btcpayserver-altcoins
- denaro
- depotdownloader
- discordchatexporter-cli
- eventstore
- formula
- galaxy-buds-client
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
- wasabibackend
- xivlauncher

---

- audiobookshelf: [broken on master](https://hydra.nixos.org/job/nixpkgs/trunk/audiobookshelf.x86_64-linux)
- github-runner: [broken on master](https://hydra.nixos.org/job/nixpkgs/trunk/github-runner.x86_64-linux)
- jackett: I can't build this on master on my machine, but Hydra says it's fine.
- msbuild: Same issue as #229476 - fails to build because mono segfaults. Not the fault of this PR at least.
- tone: [broken on master](https://hydra.nixos.org/job/nixpkgs/trunk/tone.x86_64-linux)
