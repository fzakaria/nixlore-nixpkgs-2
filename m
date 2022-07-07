From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-{beta,primehack}: cleanup
Date: Thu, 07 Jul 2022 20:30:04 +0000
Message-ID: <180567.r1032128342@nixpkgs.nixlore.dev>
In-Reply-To: <180567@nixpkgs.nixlore.dev>
References: <180567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180567#pullrequestreview-1032128342
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update the commit title to mention `16793` rather than `16792`.

Otherwise, this change appears to work fine, I got one segfault when starting a game, but it did not occur on later attempts, so I have no idea what's up with that.

I think `-DDISTRIBUTOR=NixOS` is fine, albeit I have no real way of testing whether this works because all it does is affect telemetry, and there is no preview of submitted telemetry in an emulator.
