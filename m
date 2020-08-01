From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcHEAD: 8.11.20200505 -> 8.11.20200731
Date: Sat, 01 Aug 2020 01:09:02 +0000
Message-ID: <94321.r459537411@nixpkgs.nixlore.dev>
In-Reply-To: <94321@nixpkgs.nixlore.dev>
References: <94321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94321#pullrequestreview-459537411
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me.  Thanks for fixing this up @utdemir.

It would be great if @ggreif could do a quick review of this, since he is often responsible for updating these GHC derivations here in nixpkgs.

If he signs off on this, I'm happy to merge it in.

@utdemir If he doesn't respond in a few days, feel free to ping me and I will merge it in anyway.

--------------------------------------

As for the arm build, it is unfortunate they don't "just work", but without an arm machine it is hard to debug it.  I don't think too many people actually use this ghcHEAD package set, so I'm fine with just going ahead and merging this in.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
