From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Sun, 01 May 2022 01:24:42 +0000
Message-ID: <170300.r958532318@nixpkgs.nixlore.dev>
In-Reply-To: <170300@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#pullrequestreview-958532318
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
failure is from gcc 11 bump

```
https://github.com/NixOS/nixpkgs/pull/170300

1 package blacklisted:
tests.writers

1 package failed to build:
netcoredbg

17 packages built:
ArchiSteamFarm alttpr-opentracker baget btcpayserver depotdownloader discordchatexporter-cli formula inklecate jackett nbxplorer nuget-to-nix opentabletdriver osu-lazer pinta python-language-server ryujinx wasabibackend
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
