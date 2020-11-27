From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Fri, 27 Nov 2020 04:52:20 +0000
Message-ID: <95225.c734643180@nixpkgs.nixlore.dev>
In-Reply-To: <95225@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#issuecomment-734643180
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should rebase on top of master or unstable and then squash the remaining two commits.

I'd be in favour of merging this as-is and not trying to perfect it by packaging the newest version.  
Fixing the bug in our ld.so that prevents the upgrade is _way_ outside this PR's scope I think and will probably require a core maintainer to have a look at. Given how busy they are with more important things than an obscure feature of a core library which 2/70000 packages would need, I wouldn't count on that happening anytime soon.  
Same goes for @MetaDark's #92401.

We could try would be to patch the new Mangohud to use the v4 loader again that we did manage to get working here but I think that should happen in a separate PR.
