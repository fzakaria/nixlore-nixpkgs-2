From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 03 Nov 2020 00:34:24 +0000
Message-ID: <102547.c720805525@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-720805525
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience

- With default configuration
  - Bluetooth
    - Works fine for a small amount of time, before crapping out and going out of sync
  - On high load
    - Well let's just say it isn't pretty but not unusable
- With tweaked configuration (don't ask how to tweak, I don't know, or at least it needs tweaking outside of the pipewire configuration as well)
  - Bluetooth
    - I haven't had any out of sync yet, though I do have some intermittent audio loss but at least it still stays in sync
  - On high load
    - Better but still pretty distinctive

There are other things that are pretty annoying, audio control is completely bonkers for me, `alsactl`/`alsamixer` is half broken, I have to rely on using `pactl` and the pulseaudio library shims to even change my audio with keybinds. Anyway just a couple of things off the top of my head.

Note that you may not experience some of my issues, because it's configuration dependent on more than just the pipewire configuration.

As of November 14, 2020, all of the issues I've listed have been resolved (on my system). HFP/HSP doesn't work the last time checked that out, as only the backend support is implemented, in case that is a deal breaker for anyone (as far as I can remember).
