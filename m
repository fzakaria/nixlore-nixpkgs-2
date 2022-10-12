From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 12 Oct 2022 23:11:12 +0000
Message-ID: <190129.r1139812550@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#pullrequestreview-1139812550
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Other blockers for this in my opinion:
- Lack of `runtime` and `aspnetcore` variants;
- 2 new .NET runtime versions have been released **both** with CVE fixes so I don't think this should be merged unless we managed to upgrade to them.
