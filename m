From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Thu, 17 Sep 2020 15:27:48 +0000
Message-ID: <93725.c694312470@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-694312470
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run this, the pulse/jack compatibility does not seem to work as expected; maybe I am doing something wrong? If I `LD_PRELOAD` the compatibility libs manually, things work, but the `LD_LIBRARY_PATH` hack for some reason does not work for me. (I rebased the PR to master locally, that might have an impact.)
