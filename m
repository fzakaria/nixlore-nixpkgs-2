From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 31 May 2021 14:52:47 +0000
Message-ID: <124963.c851541228@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-851541228
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now that we have access to Unreal Engine 5's source code
> 
> Who is "we"? The repo https://github.com/EpicGames/UnrealEngine is not public

You can get access to UE source code by connecting your GitHub with them. I don't like it, but it is open to anybody who wants it. I presume it's what we do with the UE4 package:

https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/games/ue4/default.nix#L76

`url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}";` - same repo, just on the UE5 branch rather than ue4.
