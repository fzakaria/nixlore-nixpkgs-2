From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3-disc-dumper: init at 3.2.3
Date: Wed, 27 Jul 2022 20:24:18 +0000
Message-ID: <182972.c1197328387@nixpkgs.nixlore.dev>
In-Reply-To: <182972@nixpkgs.nixlore.dev>
References: <182972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182972#issuecomment-1197328387
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> /nix/store/yshxqvl9g9vw497rb6qpxckfj06xdg3g-dotnet-sdk-6.0.301/sdk/6.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(1114,5): warning NETSDK1179: One of '--self-contained' or '--no-self-contained' options are required when '--runtime' is used. [/build/source/IrdLibraryClient/IrdLibraryClient.csproj]
> ```
> 
> Interesting 🤔
> 
> didn't know that

Yep, seems to go away with #182273 when using `selfContainedBuild = true` 😄
