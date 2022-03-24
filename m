From: "jnsh" <jnsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Thu, 24 Mar 2022 15:41:09 +0000
Message-ID: <165216.c1077768788@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1077768788
X-GitHub-Login: jnsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Build sandbox does not have `/usr/bin/env` or `python3`, you need to patch the script:
> > 
> > 
> > I may be missing something about your build system, but wouldn't `python3` be already present in the build environment as a dependency for `meson`?
> 
> I guess it has to do with the build-system isolation nix does but I can't explain it well like others here can ✌🏻

I see. The nix build system seems quite intriguing from what I've learned so far. Makes me want to try it out some time :)
Happy to hear the build issue was solved as well
