From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Wed, 27 Sep 2023 18:09:46 +0000
Message-ID: <199705.c1737860535@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1737860535
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't we move the users group to extraGroups?
> 
> I guess. But in the distros I tested (Ubuntu, Debian, Fedora, Arch Linux), new users are only in their own group.
> 
> What would be the use case? I could see it as a migration step, but the new group setup is already gated behind stateVersion, so I'm not sure what it'd accomplish.
> 
> What do other people think about this? I'd prefer to not do it in this PR, because it's easy to do in a follow-up PR, if wanted.

I agree that I don't think it's necessary.
