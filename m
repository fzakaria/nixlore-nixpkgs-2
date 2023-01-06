From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Fri, 06 Jan 2023 22:09:11 +0000
Message-ID: <202572.c1374191897@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1374191897
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to updated `allptr-opentracker` to `1.8.5`, which targets .NET 6.0, but there was an issue with the build. I opened an issue upstream: [trippsc2/OpenTracker#86](https://github.com/trippsc2/OpenTracker/issues/86)

This is something we can solve temporarily by using `dotnet sln remove` in `prePatch` or `postPatch`, isn't it?
