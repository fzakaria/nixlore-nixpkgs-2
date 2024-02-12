From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Mon, 12 Feb 2024 23:30:59 +0000
Message-ID: <216713.c1939781024@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#issuecomment-1939781024
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also would love to see this merged in. @bolives-hax are you still trying to get it in, or do you want someone to take over in a new PR?

The most basic things (update + fixed variables) seem to be done now. 



> The throttle plugin is broken (throttle: Plugin failed to start.) since the config.php template is missing $throttleMaxSpeed. In [Novik/ruTorrent@06222a0](https://github.com/Novik/ruTorrent/commit/06222a00375bdd0f1f1b5b58bda29e7025316428), this option was moved from within the plugin to the global configuration.

I fixed that now
