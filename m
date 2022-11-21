From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalctl spam with 1/sec 'cupsd[1394]: Expiring subscriptions'
Date: Mon, 21 Nov 2022 23:16:26 +0000
Message-ID: <195090.c1322784126@nixpkgs.nixlore.dev>
In-Reply-To: <195090@nixpkgs.nixlore.dev>
References: <195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195090#issuecomment-1322784126
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disabled avahi to work around this, but I'm not happy about it.

I've also gone the route of disabling avahi for the time being.

In a discourse thread here: 
https://discourse.nixos.org/t/cupsd-messages-littering-logs/20015 there are a few comments discussing potential ways to restructure launching the cups daemon, that would remediate the 'Expiring subscriptions' message.
