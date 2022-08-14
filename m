From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Sun, 14 Aug 2022 13:08:35 +0000
Message-ID: <181512.r1072081418@nixpkgs.nixlore.dev>
In-Reply-To: <181512@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#pullrequestreview-1072081418
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me, I'm happy to see such a useful contribution finally being merged :)

Result of `nixpkgs-review pr 181512` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  1 package failed to build:

- omnisharp-roslyn

  31 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- baget
- boogie (dotnetPackages.Boogie)
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- eventstore
- formula
- github-runner
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- nbxplorer
- netcoredbg
- nuget-to-nix
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- python-language-server
- radarr
- ryujinx
- scarab
- wasabibackend
- xivlauncher

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
