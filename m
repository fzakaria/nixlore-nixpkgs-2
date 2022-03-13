From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sun, 13 Mar 2022 17:26:42 +0000
Message-ID: <159187.c1066146305@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1066146305
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OT: extra-container does not work for me in unstable, looks like due to [logrotate: move wtmp/btmp rules to systemd · NixOS/nixpkgs@9917af7 · GitHub](https://github.com/NixOS/nixpkgs/commit/9917af7fe0e394d854a8e9548ac0a040cfc44621).
> 
> @cmm thanks for pointing this out!
> 
> Interesting side effect... It looks like extra-container/eval-config.nix only uses a subset of modules which doesn't include the user/groups . . . but even adding the user/group just fails with "services.logrotate doesn't exist" next, so it'd need some kind of knob, or moving back to logrotate. This move was mostly a cosmetic change so I don't mind either way, what do you think?

I just cursorily tried to play with a neat tool and it didn't work, no idea beyond that.  perhaps the author (that'd be @erikarvstedt) has some?
