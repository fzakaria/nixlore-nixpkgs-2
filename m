From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: using nuget packages with native binaries in them
Date: Wed, 03 Jan 2024 12:11:20 +0000
Message-ID: <181373.c1875276653@nixpkgs.nixlore.dev>
In-Reply-To: <181373@nixpkgs.nixlore.dev>
References: <181373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181373#issuecomment-1875276653
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is @YoshiRulz because we'd have to patch the `dotnet` binary to once a nuget package is downloaded, its binary executables be patched to work with the current system.

This would require us to build from source and also maintain our own fork of .NET, so the easiest method is to either use `steam-run` or a container. You can also manually patch those binaries yourself if you know how to using `patchelf`.
