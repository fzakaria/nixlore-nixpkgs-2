From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Sat, 27 Jan 2024 15:10:36 +0000
Message-ID: <187308.c1913182824@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1913182824
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it need to be fixed? Most/all programs shouldn't be using ALSA, and instead use PipeWire/PulseAudio. Intuitively it makes sense that the plugins are part of the system, but perhaps I'm wrong.
> 
> I'd rather argue for making the problematic programs _not_ use ALSA. Why does `espeak-ng` need ALSA at all?

Not sure why `espeak-ng` wants ALSA, but a lot of Linux MIDI programs seem to be using the ALSA interface. Most cases where I encountered issues related to ALSA's plugin loading came up due to MIDI interfacing attempts.
