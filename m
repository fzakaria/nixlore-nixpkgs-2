From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx not detecting JACK as an audio backend when PipeWire with JACK emulation is running
Date: Mon, 31 Jan 2022 18:05:49 +0000
Message-ID: <157529.c1026059499@nixpkgs.nixlore.dev>
In-Reply-To: <157529@nixpkgs.nixlore.dev>
References: <157529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157529#issuecomment-1026059499
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like our PortAudio is compiled without JACK support. I'm testing a tentative PR to enable it on Linux, just waiting for the large rebuild of my system to finish.

I think that will fix this.
