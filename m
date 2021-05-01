From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 17:03:42 +0000
Message-ID: <121391.c830662519@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830662519
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t have a strong opinion about this. (And the old solution still in the reflog.)

But it’s a 700MB file that everyone would need to write to disk and keep around. I am not exactly sure what callHackage does with the tarball but it seems pretty fast. So when we can get hackage2nix to also use that tarball with reasonable speed I‘d prefer that.

I personally can spare the RAM more than the disk space … For a real principled decision we would need measurements. But that’s likely not worth the effort.
