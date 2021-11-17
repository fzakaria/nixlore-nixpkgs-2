From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Wed, 17 Nov 2021 21:25:24 +0000
Message-ID: <142468.c972056126@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-972056126
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you tell what URL it was fetching, and what the error code was?  If we're using unreliable sources that's going to be a problem for builds as well down the road.  It would be nice to have a proper mirror list, but I've found that in practice the different mirrors don't have identical content for the packages.

At some point I'd like to do some work to unify all the nuget dependency gathering logic for all these packages.

#133588 might be interesting
