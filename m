From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 06 Sep 2021 10:27:19 +0000
Message-ID: <102547.c913536868@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-913536868
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly relevant log `Sep 03 17:38:08 nixos mpd[124877]: exception: Failed to enable output "Pulsef" (pulse); pa_context_connect() has failed: Connection refused`

make sure mpd runs with the same user pipewire is running with. pipewire/pulseaudio are user-level daemons.
