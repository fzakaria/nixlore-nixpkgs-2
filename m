From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 19 Jan 2022 17:08:50 +0000
Message-ID: <102547.c1016679628@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1016679628
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To run mpd with the native pipewire backend you have to setup `XDG_RUNTIME_DIR` correctly, or else mpd will not find the pipewire instance.

Note that this was only tested with `service.mpd.user = sameUserAsTheOneRunningPipewire`.
