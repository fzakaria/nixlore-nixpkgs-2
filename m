From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xivlauncher: init at 1.0.0.4
Date: Sat, 14 May 2022 20:33:53 +0000
Message-ID: <169121.r973098534@nixpkgs.nixlore.dev>
In-Reply-To: <169121@nixpkgs.nixlore.dev>
References: <169121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169121#pullrequestreview-973098534
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the issue with dotnet's parsing of command line arguments comes from MSBuild args being delimited with colons, while dotnet arguments are done with spaces. I've tried to fix this before but couldn't find a good fix other than having a seperate `msbuildFlags` array, which is kind of a bad user experience.

Seeing how this didn't break anything in nixpkgs I'm assuming it's fine, so this looks good to me :+1:

Result of `nixpkgs-review pr 169121` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- baget
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- formula
- inklecate
- jackett
- nbxplorer
- netcoredbg
- opentabletdriver
- osu-lazer
- pinta
- python-language-server
- ryujinx
- wasabibackend
- xivlauncher

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
