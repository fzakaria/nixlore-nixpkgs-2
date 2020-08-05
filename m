From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 22:34:14 +0000
Message-ID: <93725.c669555679@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-669555679
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a far better idea. If the path is module specific you would still need to re-log after enabling it but that's still an improvement. I guess the best way to do this would be to add new packages to `systemPackages` and then add a path like `/run/current-system/sw/lib/pipewire` to `LD_LIBRARY_PATH`.
