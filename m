From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Mon, 13 Sep 2021 09:08:22 +0000
Message-ID: <135810.c917991387@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-917991387
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is currently preventing me from updating my NixOS boxes as well. 4 different machines actually which share similar configs. 
> 
> `gtk4` basically hangs. `nix` dumps logs griping about `meson` and `ninja` ( perhaps a battle tested build system might be more suitable for a project like `gtk` 😡 ).
> 
> I doubt this is a Nix issue. My guess based on the logs is that `ninja` attempts `rm -r $PWD` or a similar directory deletion which has open file descriptors. 

Of you really think this is the same issue couldn't you just disable noXLibs? And why does this only occur since a recent update? I think the issue mentioned here exists since forever.
