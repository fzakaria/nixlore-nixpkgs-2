From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 16 Oct 2023 12:17:24 +0000
Message-ID: <260915.c1764350549@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1764350549
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally +1'd this based on some assumptions that turned out to be wrong. After double checking the MS site, I don't think the original progosal is even "Microsoft naming convention" but rather a bit made up.

As per [this page](https://dotnet.microsoft.com/en-us/download/dotnet), they do not have this -LTS or -Preview distinction; instead there is a list of versions, their support type (STS vs LTS) and the support phase. However, [as of next month](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core#cadence), we will have _two LTS versions in active support_ (6.0 and 8.0), and an STS version (7.0) and calling 8.0 "preview" won't really make sense as it's both the current and the LTS.

I would be ok with _warning_ users when they use the alias with no version, _if_ we want to encourage them to use an explicit version, but not this change, which I believe will add more confusion over the coming years.
