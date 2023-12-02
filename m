From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Sat, 02 Dec 2023 22:06:36 +0000
Message-ID: <253203.c1837265358@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1837265358
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > By the way, with the arrival of AM2R 1.6, the executable is switching to 64 bit, meaning that `am2r-run` needs to be tweaked.
> 
> Do we really need 32 and 64 variants of the libs?

The launcher allows the user to launch previous versions of the game (or arbitrary mods) that may be older versions and still depend on the 32-bit libs. For the user to be able to launch both the newest and previous versions of the game, both 32- and 64-bit variants of the libs are required.
