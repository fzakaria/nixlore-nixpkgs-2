From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 13:38:45 +0000
Message-ID: <102547.c846409885@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846409885
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora The two packages serve the same purpose so having both installed is largely pointless. `kmix` additionally provides a windows-like per-application volume control view. And yes they also handle volume keys. And yeah only applies to KDE, more specifically plasma users.

Pavucontrol is just a colume controller that connects to pipewire's fake pulse server with no problems. You can use `pw-mon` to see pavucontrol connecting to pipewire in real time. Or `pw-top` to get a quick overview of everything. For a more approachable view there is carla/catia/patchage (graphical patcbay tools made for JACK, they work with pipewire's JACK emulation just fine)
