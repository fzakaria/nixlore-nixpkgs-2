From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire doesn't load correct default configuration
Date: Tue, 08 Aug 2023 10:37:16 +0000
Message-ID: <180983.c1669365159@nixpkgs.nixlore.dev>
In-Reply-To: <180983@nixpkgs.nixlore.dev>
References: <180983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180983#issuecomment-1669365159
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's a "mixer control" on the sound card. Looks like none of mine have that. Also it does not seem to show up in any of the pw-dumps at all. A quick search however pointed me towards [this pipewire issue](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1866). An educated guess for moving forward would be to check the alsa card profile files that pipewire and wireplumber pull in. Maybe they don't have the patch mentioned in that issue?
