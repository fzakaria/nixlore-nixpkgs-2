From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Fri, 16 Sep 2022 14:14:12 +0000
Message-ID: <190803.r1110757441@nixpkgs.nixlore.dev>
In-Reply-To: <190803@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#pullrequestreview-1110757441
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks!

Result of `nixpkgs-review pr 190803` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  47 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- azure-functions-core-tools
- baget
- boogie (dotnetPackages.Boogie)
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_3 (dotnetCorePackages.aspnetcore_3_1)
- dotnet-aspnetcore_5 (dotnetCorePackages.aspnetcore_5_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_3 (dotnetCorePackages.runtime_3_1)
- dotnet-runtime_5 (dotnetCorePackages.runtime_5_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- dotnet-sdk_3 (dotnetCorePackages.sdk_3_1)
- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0)
- eventstore
- formula
- github-runner
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- msbuild
- nbxplorer
- netcoredbg
- nuget-to-nix
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- ps3-disc-dumper
- python-language-server
- radarr
- roslyn
- ryujinx
- scarab
- vscode-extensions.ms-vsliveshare.vsliveshare
- wasabibackend
- wasabiwallet
- xivlauncher

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
