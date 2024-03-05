From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 05 Mar 2024 00:04:47 +0000
Message-ID: <190129.c1977701258@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1977701258
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, you are correct.
> 
> For .NET 8 and earlier, only the 1xx band is available for source-building. The additional feature bands are there for non-source-build scenarios only (eg, Microsoft's binary-based build) 😞
> 
> Additional feature bands (8.0.2xx) will only be available for source-building in .NET 9 and later, where the source-build and non-source build systems essentially plan to converge.

Yes very unfortunate, this has also been confirmed by a maintainer on https://github.com/dotnet/source-build/discussions/4126#discussioncomment-8667057, so I guess we'll have to decide if we ship 8.0.2 source built or shift our entire focus on 9.0, I don't know what benefits 8.0.2xx provides but it'd be inconsistent with `dotnetCorePackages.sdk_8_0` to provide 8.0.1xx source-built while the binary ones provide 8.0.2xx
