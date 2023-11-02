From: "qazer2687" <qazer2687@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Thu, 02 Nov 2023 21:06:23 +0000
Message-ID: <251795.c1791537686@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1791537686
X-GitHub-Login: qazer2687
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This works fine for me, but I'm not getting any audio output. I'm using pipewire with pulseaudio and alsa support enabled.
> 
> Check your Roblox audio when in game. It might be zero or set to an inactive output device. Also check your audio outputs in something like Pavucontrol. Something might be set wrong there

All seems correct, Roblox shows the NoAudio Driver option in sound. There are no audio outputs that appear in pavucontrol or easyeffects.

It might be relevant that I need to run vinegar with sudo or it doesn't work. (doesn't launch at all)

UPDATE: Using su to switch to root and then running vinegar fixes the audio, running it with sudo from my user breaks it.
