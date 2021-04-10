From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pure Data crashes when attempting to connect to Jack via Pipewire
Date: Sat, 10 Apr 2021 15:34:18 +0000
Message-ID: <118835.c817154561@nixpkgs.nixlore.dev>
In-Reply-To: <118835@nixpkgs.nixlore.dev>
References: <118835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118835#issuecomment-817154561
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @jansol!

I just updated my nixos unstable channel, switched to it and rebooted and can confirm I'm now running pipewire 0.3.25.

Unfortunately, I'm still getting the same crash as above when selecting jack. I've tried changing the sample rate, frames/period and the number of periods per buffer in qjackctl but this doesn't appear to help. I also tried changing the puredata audio settings to match the sample rate and frames/period shown in qjackctl but this does not appear to help either.

I'm curious what might be different between our setups. Any chance you could share the pipewire section of your configuration? Mine is still as above. Otherwise, I have a fairly stock GNOME desktop setup, and don't think I've got any other audio configuration.

Just to clarify, pure data opens and seems to run fine with ALSA (though uses a different audio device than what I have selected in my gnome audio settings) - it's only when switching to jack in the `media` menu that it crashes immediately.
