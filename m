From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Fri, 20 May 2022 17:01:36 +0000
Message-ID: <173116.c1133126260@nixpkgs.nixlore.dev>
In-Reply-To: <173116@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#issuecomment-1133126260
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good to me, everything seems to build fine on x86_64-linux :+1:

Is the jackett failure on darwin a regression? Sadly do not have a darwin machine to check myself.

Result of `nixpkgs-review pr 173116` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  21 packages built:

- ArchiSteamFarm
- btcpayserver
- discordchatexporter-cli
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- github-runner
- inklecate
- jackett
- jetbrains.rider
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- radarr
- ryujinx
- xivlauncher
