From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 14:09:02 +0000
Message-ID: <102547.c846413608@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846413608
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only one I've heard of so far is [Helvum](https://gitlab.freedesktop.org/ryuukyu/helvum/). Anyway you can think of the pulseaudio and JACK emulation layers as "windows" into the same pipewire server. Pulseaudio applications see everything in there that a normal pulse server could have, JACK applications see that, and a few more things since the JACK API supports some things that pulse does not. Pipewire handles them all largely the same under the thin per-API facade.
