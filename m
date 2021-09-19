From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yarn fetcher
Date: Sun, 19 Sep 2021 12:19:19 +0000
Message-ID: <138233.c922464838@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233#issuecomment-922464838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to admit, I'm not really sure if we want yet another FOD-based fetcher (which is essentially a big blackbox IMHO) in `nixpkgs`. For reference, see [NixOS/nix#2270](https://github.com/NixOS/nix/issues/2270)
> 
> (Please note that there isn't a final decision, I generally support this - and try to only use FOD for dependency fetching if there's no way around it - but there are a lot of people against this).
> 
> > I didn't include the --ignore-scripts flag, as I'm still weighing pros and cons about it, happy to get more informations regarding it.
> 
> The problem is that it has sometimes scripts that download random stuff from the internet (e.g. electron IIRC) which would make the fixed-output hash unstable.

To be honest for me a reviewing a 100K lines of node-packages.nix is the bigger blackbox. With FOD I can be sure at least the pull request author did not temper with the source after running the update script.
