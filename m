From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.6
Date: Tue, 14 Sep 2021 14:53:19 +0000
Message-ID: <125736.c919228728@nixpkgs.nixlore.dev>
In-Reply-To: <125736@nixpkgs.nixlore.dev>
References: <125736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125736#issuecomment-919228728
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have locally upgraded dotnet 5 to 5.0.9 / 5.0.400.

Current status:
```
6 packages failed to build:
discordchatexporter-cli github-runner osu-lazer python-language-server ryujinx wasabibackend

19 packages built:
ArchiSteamFarm azure-functions-core-tools btcpayserver depotdownloader dotnet-sdk_3 dotnet-sdk_5 dotnetCorePackages.aspnetcore_3_1 dotnetCorePackages.aspnetcore_5_0 dotnetCorePackages.net_5_0 dotnetCorePackages.netcore_3_1 jellyfin jetbrains.rider msbuild nbxplorer omnisharp-roslyn opentabletdriver radarr roslyn vscode-extensions.ms-vsliveshare.vsliveshare
```

update: ryujinx also builds after updating the dependencies.
