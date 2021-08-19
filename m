From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Thu, 19 Aug 2021 08:03:33 +0000
Message-ID: <133786.c901698937@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-901698937
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, but jdk should be available both in `nixpkgs` and `nixos` channel i think ( have tried all kinds of versions of jdk, with and without nixpkgs / nixos prefixes and different channels), so there must be something wrong with the way that name resolution works. I can't see why some of the packages are found and not this one.

Maybe the shell needs to be reinitialized as when using home-manager.

I'll try to install it directly from the git archive in the evening and see if that works :-) I'll also post a follow up on Discourse when I have time.
