From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 02 Feb 2021 23:42:54 +0000
Message-ID: <102547.c772092458@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-772092458
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it obediently follows the defaults I have set in pavucontrol. Try nuking `~/.config/pipewire-media-session/*` and then setting the default devices in pavucontrol *before* launching anything that plays audio. That fixed some applications reverting to the wrong soundcard for me.
