From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 21 Mar 2023 17:39:15 +0000
Message-ID: <190129.c1478327262@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1478327262
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER thanks for the heads up on that. I'm sure some of the work here will still be useful.
> 
> I'm not sure I'll have time to play with this any time soon, but if you (or anyone else) want to have a go, I'd be happy to walk you through what I've done so far.

@corngood thanks! I'll try to look into how .NET 8 builds will work using the VMR and see if we can use it ourselves

I think this will be specially relevant for #217587 considering we'd be able to patch it to change the ICU path (although the VRM currently only does Linux builds, but since we can't use patchelf in macOS land it'd be nice to be able to have a source build).
