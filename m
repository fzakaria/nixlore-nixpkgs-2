From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 08 Jun 2021 02:57:45 +0000
Message-ID: <124308.c856399167@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-856399167
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just updated on unstable after 2 weeks to find this and...
> 
> `NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz nix-shell -p steam --run steam`
> 
> Steam just segfaults with this. Think that's my cue to go back to stable.

works for me, can you give more info about your environment?
this will be backported to 20.09 and 21.05
