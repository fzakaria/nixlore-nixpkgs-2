From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Wed, 28 Jul 2021 14:31:42 +0000
Message-ID: <123784.c888358062@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-888358062
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't solve pavucontrol's issues, but moving to latest pipewire (I'm on unstable) solved all these problems. It even made jack programs much easier to use… I won't go back to pulseaudio! I guess we should at least write a warning for people using pulseaudio that bluetooth is barely usable, recommending to move to pipewire.
