From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Mon, 14 Sep 2020 04:15:47 +0000
Message-ID: <93725.c691800213@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-691800213
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please tell me which, if any, of these fixes the problem so that I can try to hunt it down.

@nglen my bad. I was using your new module but I didn't override the pipewire pkg, so I was still on 0.3.7. :facepalm:  Sorry.

Also sorry about the delay. It took me a while to do many tests. I had some problems trying to use an overlay to override the pkg and my computer was running out of memory for some reason.

Now pipewire seems to work. I just tested with youtube on firefox and with vlc. The sound is really quiet with vlc. Even if the volume is 100%.

![Peek 14-09-2020 00-10](https://user-images.githubusercontent.com/24027/93043261-cb74f100-f640-11ea-8640-60b6e88b2689.gif)

The volume is also 100% in the player.

I didn't use apulse for that.
