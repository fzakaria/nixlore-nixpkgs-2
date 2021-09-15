From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.6
Date: Wed, 15 Sep 2021 08:47:43 +0000
Message-ID: <125736.c919824584@nixpkgs.nixlore.dev>
In-Reply-To: <125736@nixpkgs.nixlore.dev>
References: <125736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125736#issuecomment-919824584
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated dotnet 3.1* to the latest version.

Current status:
```
1 package failed to build:
github-runner

24 packages built:
ArchiSteamFarm azure-functions-core-tools btcpayserver depotdownloader discordchatexporter-cli dotnet-sdk_3 dotnet-sdk_5 dotnetCorePackages.aspnetcore_3_1 dotnetCorePackages.aspnetcore_5_0 dotnetCorePackages.net_5_0 dotnetCorePackages.netcore_3_1 jellyfin jetbrains.rider msbuild nbxplorer omnisharp-roslyn opentabletdriver osu-lazer python-language-server radarr roslyn ryujinx vscode-extensions.ms-vsliveshare.vsliveshare wasabibackend
```
But the github-runner package builds successfully in isolation, only failed with a test failure within nixpkgs-review...


@jonringer my updated branch is here: https://github.com/avdv/nixpkgs/tree/bump-dotnet Feel free to incorporate it into your PR, or should I just open a new one?
