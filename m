From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Fri, 28 Jul 2023 13:29:28 +0000
Message-ID: <245730.c1655686287@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1655686287
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like a general issue with buildFHSEnvBubblewrap. Maybe `"nixos"` should be added [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L46-L50), since it's a common path to have?
> 
> Is that something I can also add to my config, or does that need discussion with the Nix community?

There's probably a way to fixup locally, but I think it's best to patch nixpkgs (and possibly apply the patch locally if you don't want to wait for it to arrive in the channel.)
 
> Do you think I should close this issue?

I don't have strong feelings about it. Technically, you could create a new and more generic issue about buildFHSEnvBubblewrap breaking when run from /etc/nixos, and link this one to it.
