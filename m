From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 May 2021 13:17:04 +0000
Message-ID: <102547.c847036017@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-847036017
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there's a pre-release of WirePlumber: https://gitlab.freedesktop.org/pipewire/wireplumber/-/releases/0.3.95
> Want to try it thinking

Be my guest. The easiest way to go about it is probably to just copy the pipewire-media-session module verbatim and replicate the config json generation step from the pipewire package in a separate wireplumber package (which adds a dependency on pipewire proper for `spa-json-dump`, but that is probably required anyway so no big deal). Ask away if you encounter problems with that. As for how to best handle the Lua side of things, I have no idea how to best deal with that.



I'm also interested in playing around with the above mentioned Helvum but that involves figuring out one of the many ways to package Rust applications, which is something I've been putting off for a long time already...
