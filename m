From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: support JACK and sndio audio backends
Date: Mon, 09 May 2022 18:14:39 +0000
Message-ID: <172002.c1121422350@nixpkgs.nixlore.dev>
In-Reply-To: <172002@nixpkgs.nixlore.dev>
References: <172002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172002#issuecomment-1121422350
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't seem to get JACK support working, but I only have emulated JACK support via Pipewire. I set `media.cubeb.backend` to `jack` and It always falls back to `pulse-rust` until I set `PULSE_SERVER=`, which is when it falls back to alsa.
