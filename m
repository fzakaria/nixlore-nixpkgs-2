From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 21 Mar 2023 17:05:17 +0000
Message-ID: <190129.c1478275312@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1478275312
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The method of building .NET from source on 8 and forward is changing to the [VMR](https://github.com/dotnet/announcements/issues/241) and the `dotnet/source-build` repo will no longer be used from .NET 8 forward.
Will this build process work with that or will it need to be created separately? (since .NET 8 is coming on November)
Another thing to note is that currently it doesn't support offline building and there are a few things that can't be built from source (I haven't looked much into it, don't know if it'd be an issue for us).

Considering this will be the future for the builds of .NET (and that .NET 7 and earlier can't build all releases from source, including the ones that fix security vulns), we might want to focus on that instead.
