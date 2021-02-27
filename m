From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.4.2 -> 0.5.0
Date: Sat, 27 Feb 2021 16:30:24 +0000
Message-ID: <114528.c787098635@nixpkgs.nixlore.dev>
In-Reply-To: <114528@nixpkgs.nixlore.dev>
References: <114528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114528#issuecomment-787098635
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm a bit confused by that. Pretty sure it isn't related. 

The linux logs say something about pandoc failing to build, and the macOS logs are useless. It looks like shellcheck does depend on pandoc, and my bashup.events expression does use shellcheck, but the only expedient fixes there would be disabling check or removing shellcheck (and this seems pointless--I imagine a lot of things are broken if shellcheck isn't building).

I tried building pandoc locally from master and get a test failure in `/nix/store/9lqa8rf65wvm6n6dhhafjk91fnx0f9iy-streaming-commons-0.2.2.1.drv`. I guess this means something is up with hackage, but I haven't the foggiest.
