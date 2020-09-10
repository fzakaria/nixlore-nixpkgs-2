From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Thu, 10 Sep 2020 21:20:17 +0000
Message-ID: <93725.c690738206@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-690738206
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the PulseAudio and JACK libraries into separate outputs on the package for a number of reasons. The error is saying that these outputs don't exist. Are you using the versions of these packages provided in the newest commit or do you have some kind of overlay?

Edit:
You can see the commit here: 1062b7b.
