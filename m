From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Wed, 10 Nov 2021 06:57:44 +0000
Message-ID: <142468.c964838102@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-964838102
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Helping hand would be great! I don't have access to my x86_64 machine at the moment, so it would be very problematic for me to update these.

@prusnak I have started to update dependent packages. Got stuck on msbuild where I still need to figure out how the update script should be called.

See https://github.com/prusnak/nixpkgs/compare/dotnet-update...avdv:dotnet-update

TODO:

- [x] alttpr-opentracker
- [x] eventstore
- [x] github-runner
- [x] msbuild
- [x] omnisharp-roslyn
- [x] python-language-server
- [x] roslyn
- [x] wasabibackend

22 packages built:
ArchiSteamFarm azure-functions-core-tools btcpayserver depotdownloader discordchatexporter-cli dotnet-aspnetcore dotnet-netcore dotnet-sdk dotnet-sdk_3 dotnetCorePackages.aspnetcore_3_1 dotnetCorePackages.runtime_3_1 jellyfin jetbrains.rider nbxplorer netcoredbg opentabletdriver osu-lazer prowlarr radarr ryujinx vscode-extensions.ms-vsliveshare.vsliveshare wasabiwallet
