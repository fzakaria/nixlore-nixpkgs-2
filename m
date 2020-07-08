From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libinput: Fix commands
Date: Wed, 08 Jul 2020 16:21:03 +0000
Message-ID: <92715.r444928946@nixpkgs.nixlore.dev>
In-Reply-To: <92715@nixpkgs.nixlore.dev>
References: <92715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92715#pullrequestreview-444928946
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the following
```
❯ sudo ./result-bin/bin/libinput measure touchpad-tap                                                                                        
Touchpad: /dev/input/event15

Ready for recording data.
Tap the touchpad multiple times with a single finger only.
For useful data we recommend at least 20 taps.
Ctrl+C to exit
Touch sequences detected: 20
^C
Time: 
  Max delta: 96ms
  Min delta: 55ms
  Average delta: 71ms
  Median delta: 69ms
  90th percentile: 91ms
  95th percentile: 96ms
```

No issues.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
