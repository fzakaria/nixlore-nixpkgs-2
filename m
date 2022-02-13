From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 7.1 -> 7.2
Date: Sun, 13 Feb 2022 14:34:16 +0000
Message-ID: <159820.c1038160067@nixpkgs.nixlore.dev>
In-Reply-To: <159820@nixpkgs.nixlore.dev>
References: <159820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159820#issuecomment-1038160067
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your machine is better than mine apparently, I'm still running my own `nixpkgs-review`. ~I don't see how this would affect `wine-wayland`, it uses its own sources and inherits `mono` from stable, which I didn't touch.~ Okay, I misread, it does inherit mono from `unstable`. I guess it shouldn't until it's been bumped to a higher version than `7.0-rc2`.
