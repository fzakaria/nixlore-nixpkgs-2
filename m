From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Thu, 19 Jan 2023 11:24:12 +0000
Message-ID: <211120.c1396825659@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1396825659
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the sandbox option is true for linux by default [nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox)
> 
> did you turn it off? if not then its on, if you did turn it off then turn it on


> ```
> Linux raspberrypi 5.15.61-v7+ #1579 SMP Fri Aug 26 11:10:59 BST 2022 armv7l GNU/Linux
> ```

I am on Linux so it should be turned on by default then (and I did not turn it off)... still I am seeing the behavior described.

> There shouldn't be a difference

Seems there is though...

> there's some other issue and the /bin/sh issue is just a symptom of it

What do you suggest ? I must say I am really puzzled by all of this...
