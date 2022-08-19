From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Fri, 19 Aug 2022 05:18:02 +0000
Message-ID: <187359.c1220262618@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1220262618
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that I have https://github.com/NixOS/nixpkgs/pull/179630 laying around, unfinished because I wanted to make the same changes you did here :).

You can probably copy the relevant changes to `nuget-to-nix` here, which will allow you to replace the remaining scripts - both ArchiSteamFarm (where the arch emulation is not needed, dotnet will happily restore packages for another RID) and jellyfin should work properly then
