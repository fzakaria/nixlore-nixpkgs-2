From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Tue, 04 Aug 2020 18:26:26 +0000
Message-ID: <93725.c668754301@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-668754301
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you give more info for how to test this? i was not able to get any kind of audio output with any of `aplay`, `paplay`, or `jack_simple_session` with this. `qjackctl` saw a jack server running, but `jack_simple_session` was not able to connect to it and neither was `cadence`. `pavucontrol` listed a number of devices in the "configuration" tab, but the only setting for any of them was "off".
