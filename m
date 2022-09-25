From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfeed: 1.5 -> 1.6
Date: Sun, 25 Sep 2022 19:32:21 +0000
Message-ID: <187680.c1257263201@nixpkgs.nixlore.dev>
In-Reply-To: <187680@nixpkgs.nixlore.dev>
References: <187680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187680#issuecomment-1257263201
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works for me on darwin, test scenario:
```
$ mkdir -p ~/.sfeed/feeds
$ cp results/sfeed/share/doc/sfeed/sfeedrc.example ~/.sfeed/sfeedrc
$ export PATH=$PWD/results/sfeed/bin:$PATH
$ sfeed_update
$ sfeed_plain ~/.sfeed/feeds/*
$ sfeed_curses ~/.sfeed/feeds/*
```
https://user-images.githubusercontent.com/688044/192162022-28385a59-30ab-485d-a638-0d316a1a8a67.png
