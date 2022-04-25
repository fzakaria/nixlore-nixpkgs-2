From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Mon, 25 Apr 2022 18:15:15 +0000
Message-ID: <170300.c1108888211@nixpkgs.nixlore.dev>
In-Reply-To: <170300@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#issuecomment-1108888211
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, do any of you happen to know if I could add `pkgs/build-support/dotnet` to CODEOWNERS? I'd like to get notified and review the changes when someone touches it.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netcoredbg

  16 packages built:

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
- opentabletdriver
- osu-lazer
- pinta
- python-language-server
- ryujinx
- wasabibackend

I've confirmed that `netcoredbg` also fails to build on master, that's not a regression.
