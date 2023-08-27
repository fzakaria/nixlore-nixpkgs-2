From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sun, 27 Aug 2023 07:17:04 +0000
Message-ID: <251626.c1694592105@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694592105
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wondering about this as well, but the README introduces it as `nix-shellify`: https://github.com/danielrolls/shellify
> 
> @danielrolls Why not just change the `.cabal` file to call the executable `nix-shellify`?

I tried but cabal seems to use the project name which is a pain to change and has a hyphen. If you can see a way to change the binary name in cabal I agree it would be a better way.

 
> (I've never seen `nix-shellify`, but I think it is a neat idea. You should really write an announcement post on the NixOS discourse when you have in a state where you're happy to share it with people!)

Thank you. I did this but over eagerly before it was easy to download and before the asciinema examples. I'll reply to the post when this is in master. I'm not sure whether it'll bump the post or what the etiquette is there.
