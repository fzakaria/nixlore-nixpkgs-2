From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Thu, 10 Sep 2020 16:36:27 +0000
Message-ID: <93725.c690471084@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-690471084
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this blocked on something else or just waiting on progress of its own? Might be worth bumping the version to 0.3.11 while at it, as there seem to have been quite a few fixes for the JACK and pulseaudio modules.

On an unrelated note, is there any documentation for configuring pipewire? I tried pw-cat but it complains about no modules available, although pw-cli does show that it has detected all my audio interfaces.
