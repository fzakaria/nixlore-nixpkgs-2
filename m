From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio fails to start on nixos-unstable with linuxPackages_latest.
Date: Tue, 03 Nov 2020 07:55:53 +0000
Message-ID: <95243.c720960794@nixpkgs.nixlore.dev>
In-Reply-To: <95243@nixpkgs.nixlore.dev>
References: <95243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95243#issuecomment-720960794
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are `ALSA_CONFIG_UCM`, `ALSA_CONFIG_UCM2` and `ALSA_CONFIG_TPLG` env variables. Setting them should allow you use custom ucm and topology without rebuilding.
