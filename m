From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 07 Jan 2021 23:48:00 +0000
Message-ID: <102547.c756455584@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-756455584
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are sample config files in the repo so changing the current module to generate a config in the new format shouldn't be too difficult. What is unclear to me is how the new config file relates to the `/etc/pipewire-media-session.d/with-*` files that were used to enable the compat modules. I'd like to update this ASAP for stability reasons as well (there are a bunch of very regularly occuring crashes in 0.3.18 that have been fixed in 0.3.19 AFAIK) but unfortunately I'm tied up with other things for the next few days.
