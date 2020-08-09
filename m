From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vend: Use nix-community fork of vend.
Date: Sun, 09 Aug 2020 17:18:33 +0000
Message-ID: <94574.c671078095@nixpkgs.nixlore.dev>
In-Reply-To: <94574@nixpkgs.nixlore.dev>
References: <94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94574#issuecomment-671078095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've checked a few packages and the upstream replacements seems to work.
> 
> Upstream has also removed `fatih/color` which was the only dependency. [nomad-software/vend@bb65bee](https://github.com/nomad-software/vend/commit/bb65beea4dcfb4b8f825843ef1f58cb0bd298347)
> 
> Assuming that the upstream version is suitable for us to use I think we could just pin the version and disable the update bot.
> 
> Adding a warning should be sufficient to prevent accidental upgrades in the event someone does try to bump it manually.
> 
> Update:
> 
> Upstream `vend` works for the original six packages and only two of them need hash changes.
> 
> However it breaks `telegraf`.

So the only patch left would be the mod-tidy one? @c00w what is your opinion about having the fork?
