From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 02:59:05 +0000
Message-ID: <93725.c668949704@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-668949704
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so here are all the things i've gotten working on my setup with `0.3.9`, in no particular order:
- `paplay`
- `pavucontrol`
- `qjackctl`
- `jack_simple_client`
- `aplay` (requires `-D pipewire`, it does not seem to set itself as the default alsa device)
- `firefox`

cadence still appears broken. can you test on your end?
