From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.6.0 -> 1.7.0
Date: Sun, 04 Apr 2021 15:24:23 +0000
Message-ID: <118466.c813051548@nixpkgs.nixlore.dev>
In-Reply-To: <118466@nixpkgs.nixlore.dev>
References: <118466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118466#issuecomment-813051548
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 118466` at [58876f2](https://github.com/NixOS/nixpkgs/commit/58876f23b362465aa61d63295c8e1e49833572ad) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
> 2 packages built successfully:
> 2 suggestions:
> * warning: [stale-substitute](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md)
>   Stale substituteInPlace detected.
>   substituteStream(): WARNING: pattern 'aiohttp>=3.6.0,<3.7.0' doesn't match anything in file 'requirements.txt'
>   Near pkgs/development/python-modules/discordpy/default.nix:48:0:
>   ```
>      |
>   48 |     description = "A python wrapper for the Discord API";
>      | ^
>   ```
> * warning: [stale-substitute](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md)
>   Stale substituteInPlace detected.
>   substituteStream(): WARNING: pattern 'websockets>=6.0,!=7.0,!=8.0,!=8.0.1,<9.0' doesn't match anything in file 'requirements.txt'
>   Near pkgs/development/python-modules/discordpy/default.nix:48:0:
>   ```
>      |
>   48 |     description = "A python wrapper for the Discord API";
>      | ^
>   ```
>
> Result of `nixpkgs-review pr 118466` at [58876f2](https://github.com/NixOS/nixpkgs/commit/58876f23b362465aa61d63295c8e1e49833572ad) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
> 2 packages built successfully:
> 2 suggestions:

I must say, I am a really big fan of this bot. Fixed these suggestions :)
