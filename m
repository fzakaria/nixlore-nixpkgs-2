From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: needs xdg-user-dirs
Date: Mon, 23 May 2022 01:05:04 +0000
Message-ID: <173599.c1134050088@nixpkgs.nixlore.dev>
In-Reply-To: <173599@nixpkgs.nixlore.dev>
References: <173599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173599#issuecomment-1134050088
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, that would make sense. `esphome` calls out to `pio` but blows up almost immediately on recent `nixos-unstable` because it tries to call `xdg-user-dirs`. I must admit I haven't tried `pio` on its own, so it might be that however `esphome` is exercising it is what is causing the issue and isn't technically a `pio` problem. 
Would you be more comfortable with a comment in there as to why?
