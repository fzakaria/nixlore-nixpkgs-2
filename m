From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 08:23:57 +0000
Message-ID: <181009.c1181469453@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181469453
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply! 

> can reproduce the error from [pinpox/lollypops#2](https://github.com/pinpox/lollypops/issues/2) (no `hostName`), adding a defaultText to the option there fixes that.

I'm still not able to reproduce the `hostName` error when all hosts in `nixosConfigurations` have `networking.hostName` set. I created a [minimal flake](https://gist.github.com/pinpox/2fba76132c888b0ef5ce2d8763aa4bfb) example to test this, but I don't know how to run `nix run '.' -- -v my-host-one` without deploying it on my notebook. How did you reproduce the error in the `kartoffel` configuration?

> in that case it really is a problem with using module arguments for things they aren't very good at,

Can you elaborate on what you mean by that? Is passing flake inputs to modules not intended, if so what is generally the best practice access the flake inputs in modules? 

> > Also pinging @pennae as he might be able to help with this.
> 
> they

Sorry, apologies.
