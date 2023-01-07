From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7.0: 7.0.100 -> 7.0.101
Date: Sat, 07 Jan 2023 00:16:23 +0000
Message-ID: <206768.c1374287921@nixpkgs.nixlore.dev>
In-Reply-To: <206768@nixpkgs.nixlore.dev>
References: <206768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206768#issuecomment-1374287921
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BeatsaberModManager defines .NET 7.0:

https://github.com/NixOS/nixpkgs/blob/3ad7b8a7e8c2da367d661df6c3742168c53913fa/pkgs/games/BeatSaberModManager/default.nix#L41-L42

And this matches upstream:

https://github.com/affederaffe/BeatSaberModManager/blob/755bf9d3a0ff8c19965a92f216f711a2a52e1c4d/BeatSaberModManager/BeatSaberModManager.csproj#L4

But upstream also vendors a dependencies `BSIPA-Linux` which specifies .NET 6.0

https://github.com/geefr/BSIPA-Linux/blob/81788f58b75f0510a2c534ebe34f11827e167e07/IPA-bin/IPA-bin.csproj#L5

I think it's an issue with the package, not with this change.
