From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Thu, 13 May 2021 14:42:36 +0000
Message-ID: <106128.c840608609@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-840608609
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this gets packaged it should be integrated in the pipewire NixOS module alongside the current pipewire-media-session. Haven't bothered looking into it yet since there hasn't been a release in ages and I'm fairly sure the previous release doesn't work with the current pipewire.

And it is definitely desirable to package this, since wireplumber supports scripting for smart automatic routing in fancier setups that aren't served sufficiently with only a single default card for input and output respectively. So essentially everyone who would use the pro audio profile on their main soundcard.

Checking on the releases page, looks like there is a 0.4.0 release coming up soon. I'll look into it once that lands (unless someone beats me to it)..
