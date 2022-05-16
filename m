From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 5 is EOL
Date: Mon, 16 May 2022 19:46:12 +0000
Message-ID: <173115.c1128068316@nixpkgs.nixlore.dev>
In-Reply-To: <173115@nixpkgs.nixlore.dev>
References: <173115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173115#issuecomment-1128068316
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, I'm not sure if we have any policy regarding packages removal, for nixpkgs in general or specifically for it's dotnet part

I think we should just mark it as depricated, as many projects do still use it upstream. Dotnet version 3 is also still commonly used, so I dont expect it would be realistic to remove version 5 any time soon.

> There is at least one package, which currently uses dotnet 5 sdk

`buildDotnetModule` also uses dotnet 5 by default, I'll go ahead and switch that over now. See #173304. That doesnt mark dotnet 5 as deprecated or change anything from a SDK perspective, just some preperation work.
