From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Tue, 07 Dec 2021 15:01:04 +0000
Message-ID: <147557.c988006643@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-988006643
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Synthetica9 thanks for checking that! Are you sure the test doesn't just dump core without the change? Could you add a `env` to the program so we can see what the environment variables are?
> 
> I must say I'm mystified how this could cause a coredump, it should be the exact same behavior :-/

Yep, when I just run it unmodified (or with only the overlay) it works on this PR. I'm also quite flabbergasted on the how and why of this crash tbh
