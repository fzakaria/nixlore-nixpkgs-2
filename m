From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 03 Sep 2021 22:17:25 +0000
Message-ID: <102547.c912840492@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-912840492
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like mpd + pipewire is broken. Since the version with a native pipewire backend is yet released, I tried both the pulseaudio and jack emulation. It was denied connection to both. I don't have much knowledge of either though, so I may have made a mistake. Possibly relevant log `Sep 03 17:38:08 nixos mpd[124877]: exception: Failed to enable output "Pulsef" (pulse); pa_context_connect() has failed: Connection refused`

Are you running master on your system? because the unstable channel does not have ` 0.3.34` yet.
