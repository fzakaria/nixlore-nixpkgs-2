From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Thu, 28 Sep 2023 21:24:13 +0000
Message-ID: <257300.c1740025157@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1740025157
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont think I have met an "experimental"

Search "experimental" in the manual and you'll find plenty. A few that come to mind:

- `boot.initrd.systemd.enable`
- `networking.useNetworkd`
- `hardware.nvidia.powerManagement`

> "unstable"

IIRC there are some hidden options with an unstable interface while they are refined. I might be making this up.

> "broken"

Take `power.ups` for example: Its options are "incomplete" at best, requiring config files to be manually created. I'd argue these are "broken" because it's exceedingly difficult to use these options for any useful purpose. That's not because of a single bug, but because the whole module is poorly set up.

---

But I think I'm derailing the conversation here. The point was simply that statements like "experimental", "broken", "unstable" are statements about nixpkgs maintenance. Maybe there are even better, more objective labels. The label "advanced" makes assumptions about the comfort level of a user with a given option, which varies wildly.
