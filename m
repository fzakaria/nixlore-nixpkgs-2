From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 27 Mar 2022 03:05:11 +0000
Message-ID: <163075.c1079826845@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#issuecomment-1079826845
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is redundant though now it becomes more of a policy/design question of which sound server should be used by default on NixOS without the pressure of clashing between pulseaudio and pipewire causing issues.

(So far I have had a better experience with pipewire, when compiling stuff the rtkit support reduces stuttering that I normally experienced when the CPU had a complete workload)
