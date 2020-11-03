From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Tue, 03 Nov 2020 06:48:53 +0000
Message-ID: <102514.c720937329@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-720937329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimmitng the commit log, it seems to create a socket pulseaudio would:

https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/d180b8d9272b72815d28fc4c56b962a4c53fa713#f196078120be2e82814fa95fe9498f38c957f3b0_0_669

No idea if it is enabled by default or how it can be enabled.

It also looks like it was later split into a separate module:

https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/f0102fd490b7da4bce9cb4f1b2a62de95d122269

but I do not see any new files in `out`, `lib` or `pulse` outputs.
