From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: enable videoio on darwin
Date: Fri, 11 Sep 2020 19:09:23 +0000
Message-ID: <97633.c691265792@nixpkgs.nixlore.dev>
In-Reply-To: <97633@nixpkgs.nixlore.dev>
References: <97633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97633#issuecomment-691265792
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need python to test with it. e.g. `nix-shell -I nixpkgs=./nixpkgs -p opencv4` isn't enough for me to test. Copying from my shell.nix, I tried `nix-shell -I nixpkgs=./nixpkgs -p python37.opencv4` but that failed so I'm going to have to spend more time on it another day. 

`nix-shell -I nixpkgs=./nixpkgs -p opencv4` did compile `opencv` for me on Sierra without errors though

Note: my system also might not be the most representative since I've got opencv installed in many forms already. I'll use --pure to help limit the external interaction though
