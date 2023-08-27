From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sun, 27 Aug 2023 07:11:53 +0000
Message-ID: <251626.c1694591115@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694591115
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't prefix any other binary in nixpkgs with nix- just to signify that it was installed with nix.

I was wondering about this as well, but the README introduces it as `nix-shellify`: https://github.com/danielrolls/shellify

@danielrolls Why not just change the `.cabal` file to call the executable `nix-shellify`?

(I've never seen `nix-shellify`, but I think it is a neat idea.  You should really write an announcement post on the NixOS discourse when you have in a state where you're happy to share it with people!)
