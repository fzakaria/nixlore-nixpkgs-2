From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 14 Jul 2021 13:50:15 +0000
Message-ID: <102547.c879909791@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-879909791
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HDMI breakage appears to be an alsa problem: [problem reported on the pipewire tracker](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1252) where discussion points towards an [alsa-lib issue](https://github.com/alsa-project/alsa-lib/issues/143)

EDIT: also reported with pulseaudio, see #128925
