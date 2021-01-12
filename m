From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Tue, 12 Jan 2021 08:29:46 +0000
Message-ID: <109050.c758494340@nixpkgs.nixlore.dev>
In-Reply-To: <109050@nixpkgs.nixlore.dev>
References: <109050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050#issuecomment-758494340
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should probably also quote more variables generally in the nix-writers. just to have a uniform style (more quoting is better than less quoting)
> 
> Do we maybe want to add an optional strip argument to writeHaskell, writeC, writeRust? and inherit it in the call to makeBinWriter?

I added a strip argument to those, good idea :-)
i wish we had "rustcWithPackages" or something, but I am not familiar enough with rust internals to write that yet, and its out of scope of this pr I think.
