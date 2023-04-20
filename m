From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BROKEN PACKAGE: Bottles doesn't start at all after the last update
Date: Thu, 20 Apr 2023 12:14:48 +0000
Message-ID: <226766.c1516224929@nixpkgs.nixlore.dev>
In-Reply-To: <226766@nixpkgs.nixlore.dev>
References: <226766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226766#issuecomment-1516224929
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the Library tab, it seems that Bottles depends on `programs.dconf.enable` for it to work. Looking upstream, the cause seems to be [these lines](https://github.com/bottlesdevs/Bottles/blob/084a7987859fcc455f2675e6bdce8c499ac14b13/bottles/frontend/windows/main_window.py#L206-L211).
> 
> I'm not knowledgeable on how it should be fixed, though.

So, if I manually add `programs.dconf.enable = true` to my `configuration.nix`, will that fix it?
