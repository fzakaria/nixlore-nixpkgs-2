From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Sun, 10 Dec 2023 00:47:11 +0000
Message-ID: <123784.c1848798559@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-1848798559
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've conducted a proper test later and found no statistically significant difference in CPU usage.

There seem to be a fluke in my initial brief testing (i rushed with it) - maybe firefox just happened to do something else at that time, but i suspect I've incorrectly compared 2 different scenes of the same video, so compression load on CPU was different.

So then pipewire seem to be the way to go.
