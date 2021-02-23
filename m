From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 23 Feb 2021 15:45:15 +0000
Message-ID: <102547.c784296313@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-784296313
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares Pipewire sets the output in `~/.config/pipewire-media-session/default-routes`, but after a reboot it uses line out again.

Additional info: in pavucontrol `Line Out` has `(plugged in)` after it, while `Headphones` does not. Maybe pipewire thinks that headphones are not connected, even though they are.
