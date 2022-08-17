From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Wed, 17 Aug 2022 15:28:53 +0000
Message-ID: <187133.c1218165797@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1218165797
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this version of dotnet has any new nuget packages that need to be bundled with the SDK, see the comment in the update script for more info. Have you checked if that's the case?

I am not exactly sure on how to check but I'll look into it

> Also, commit title should be `dotnet-sdk_7_0: init at 7.0.0-preview-7.22377.5`

I wasn't sure on how to handle multi-package updates, because this also introduces `dotnetCorePackages.sdk_7_0`, `dotnetCorePackages.runtime_7_0` and `dotnetCorePackages.aspnetcore_7_0`
