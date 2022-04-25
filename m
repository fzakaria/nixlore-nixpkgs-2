From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet-sdk: 6.0.201 -> 6.0.202
Date: Mon, 25 Apr 2022 07:28:21 +0000
Message-ID: <168486.c1108179022@nixpkgs.nixlore.dev>
In-Reply-To: <168486@nixpkgs.nixlore.dev>
References: <168486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168486#issuecomment-1108179022
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting the following error for osu-lazer:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/368w2xwqib74kpn650sm562ad3ifc094-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/bbr88j9h3dmfg9147r3fha1zjdqj2v48-dotnet-sdk-6.0.202/sdk/6.0.202/NuGet.targets(564,5): error : The process cannot access the file '/build/tmp.QExyqLusF0/.nuget/NuGet/nugetorgadd.trk' because it is being used by another process. [/build/source/osu.Game.Rulesets.Catch/osu.Game.Rulesets.Catch.csproj]
```
