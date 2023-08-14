From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useDotnetFromEnv's DOTNET_ROOT detection
Date: Mon, 14 Aug 2023 16:57:09 +0000
Message-ID: <249091.r1577265863@nixpkgs.nixlore.dev>
In-Reply-To: <249091@nixpkgs.nixlore.dev>
References: <249091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249091#pullrequestreview-1577265863
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test using the result of `combinePackages` outside of Nix (ie. by building a project with the `dotnet` cli or running a framework-dependant binary). Cause I think that the wrapper with the `icu` library was included for this reason - otherwise in such an usage dotnet can't with the globalization lib
