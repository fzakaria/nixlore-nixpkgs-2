From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boswars: init at 2.8
Date: Mon, 10 Jul 2023 08:56:04 +0000
Message-ID: <242488.c1628530862@nixpkgs.nixlore.dev>
In-Reply-To: <242488@nixpkgs.nixlore.dev>
References: <242488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242488#issuecomment-1628530862
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe it's normal but I couldnt start the game on sway:
```
$ echo $SDL_VIDEODRIVER
 wayland
$ results/boswars/bin/boswars 
Can't open file 'preferences.lua': No such file or directory
Couldn't initialize SDL: No available video device
```
