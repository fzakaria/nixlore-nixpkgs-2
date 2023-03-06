From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: Include libnghttp2 in the FHS.
Date: Mon, 06 Mar 2023 05:56:53 +0000
Message-ID: <219632.c1455499032@nixpkgs.nixlore.dev>
In-Reply-To: <219632@nixpkgs.nixlore.dev>
References: <219632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219632#issuecomment-1455499032
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why you aren't seeing the fonts or icons, but it probably doesn't impact this PR.

I was testing that Battle.net is able to install: 

```
# Get a clean test environment. Lutris likes to scatter files everywhere.
rm -r ~/.wine ~/.config/lutris ~/.local/share/lutris ~/.cache/lutris ~/.cache/wine ~/.cache/winetricks
# Run lutris first to download the runtime to ~/.local/share/lutris
./results/lutris/bin/lutris
# After the runtime is downloaded, install Battle.net.
./results/lutris/bin/lutris lutris:blizzard-battlenet-standard
```
