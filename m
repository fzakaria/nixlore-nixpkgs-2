From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Mon, 15 May 2023 11:25:18 +0000
Message-ID: <231989.c1547676581@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1547676581
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @EvilMav hi, can you explain how are you testing this ? nothing in nixpkgs is importing `gpib-ctypes`
> 
> I haven't yet tried testing, just eyeballing the code. It was actually on my TODO list for today to package for lab use ^^ It can be used optionally e.g. by `pyvisa-py` to access GPIB devices, so it should probably also go into `optional-dependencies` there.

greetings !

nothing in nixpkgs is importing gpid_ctypes so from nixpkgs point of view, its not being used, it needs to be added to `pkgs/top-level/python-packages.nix` so that it can be used in nixpkgs
