From: "tsujp" <tsujp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Sun, 01 Nov 2020 11:21:01 +0000
Message-ID: <102242.c720072745@nixpkgs.nixlore.dev>
In-Reply-To: <102242@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#issuecomment-720072745
X-GitHub-Login: tsujp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh you beat me to `greetd`!

WRT 

> Should I move the packages to `pkgs/applications/display-managers/`?
> greetd isn't really a display manager, but it's close...

It does manage the _actual_ session managers and so is a part of that system, I'd say it's fine to put it in `display-managers` (that's where I had it in my implemented nix package). If you need any assistance let me know (I'm ultra new to Nix so I think you've definitely got this) and I'll see if I can assist :)
