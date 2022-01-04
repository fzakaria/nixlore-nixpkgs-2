From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale 3.1.0 fails to build on ZFS
Date: Tue, 04 Jan 2022 20:48:49 +0000
Message-ID: <153473.c1005159827@nixpkgs.nixlore.dev>
In-Reply-To: <153473@nixpkgs.nixlore.dev>
References: <153473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153473#issuecomment-1005159827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce by running
```sh
git clone https://github.com/Kozea/Radicale.git
cd Radicale
git checkout v3.1.0
sed -i '/addopts/d' setup.cfg
nix-shell https://github.com/NixOS/nixpkgs/archive/a06f2818.tar.gz -A radicale
pytest
```
on any system.
