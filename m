From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Tue, 14 Feb 2023 13:29:11 +0000
Message-ID: <216285.c1429750667@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1429750667
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't like is the current shape of said attrset

Oh well, it's a proof of concept. I'm sure there's a lot to polish, thanks for the notice though.

> If a nuget name and a dll name are the same as the bin name, it should be possible to omit them by using optional args.

Noted.

> Also, buildDotnetModule currently have an argument runtimeId, which I think is equivalent to your arch attribute

Yeah, like for the previous ones, it's a proof of concept, I didn't make a PR to nixpkgs yet or anything.

> Did fsautocomplete work for you in the end?

Yes, it totally works! (tried TFM net6.0 and net7.0)

![image](https://user-images.githubusercontent.com/31178401/218752318-2096d2e3-61ea-4ab2-b894-0436e5a7d23b.png)

In case you decide to reproduce my env, from [my dotfiles](https://github.com/WhiteBlackGoose/dotfiles/tree/nixos/envs) you will need `dotnet.nix` and `dotnet-tool.nix` (and then just `nix-shell -p dotnet.nix`)
