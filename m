From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.6.1196 -> 1.9.8.1344
Date: Thu, 11 Feb 2021 14:57:57 +0000
Message-ID: <112517.c777534940@nixpkgs.nixlore.dev>
In-Reply-To: <112517@nixpkgs.nixlore.dev>
References: <112517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112517#issuecomment-777534940
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about leaving the module as it was, i.e. only using the ALSA version?

Given that PulseAudio isn't really supposed to be run system wide anyway([1][1], [2][2]), I think it's better to merge updates and introduce the PulseAudio pkg for those that want to use it.

The PulseAudio version of the module would make much more sense run as user service if anyone wants to make one.

[1]: https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/WhatIsWrongWithSystemWide/
[2]: https://github.com/NixOS/nixpkgs/blob/a58a0b5098f0c2a389ee70eb69422a052982d990/nixos/modules/config/pulseaudio.nix#L108
