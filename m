From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Fri, 10 Mar 2023 15:42:29 +0000
Message-ID: <220160.c1463987107@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1463987107
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> Thanks a lot for the fix. I just have two questions:
> 
> * Do I need to change the nix-channel by using: `nix-channel --add https://nixos.org/channels/nixpkgs-unstable`?

The issue was fixed on unstable, there was no issue on stable, so any channel works as long as it gets updated by Hydra and you do `nix-channel --update`

> * I read in the documentation that there is a delay to update a channel but how can I update the derivations?  Is it sufficient to do `nix-channel --update` ?

There is a tracker https://nixpk.gs/pr-tracker.html?pr=220437
