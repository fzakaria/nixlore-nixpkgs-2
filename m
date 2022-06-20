From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 5 is EOL
Date: Mon, 20 Jun 2022 17:04:34 +0000
Message-ID: <173115.c1160672968@nixpkgs.nixlore.dev>
In-Reply-To: <173115@nixpkgs.nixlore.dev>
References: <173115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173115#issuecomment-1160672968
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > See #175354 as well, it adds a warning whenever dotnet version 5 is used. Not using a throw for now since a few packages depend on it and I dont have the time to clean that all up at the moment.
> 
> Can you provide a list of packages that need updating?

Based on a quick grep:

* pkgs/servers/nosql/eventstore/default.nix
* pkgs/applications/science/logic/formula/default.nix
* pkgs/applications/blockchains/wasabiwallet/default.nix
* pkgs/development/tools/build-managers/msbuild/default.nix
