From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: Point to the correct commit SHA for 8.5.3 release
Date: Tue, 06 Dec 2022 21:43:37 +0000
Message-ID: <204761.c1340049735@nixpkgs.nixlore.dev>
In-Reply-To: <204761@nixpkgs.nixlore.dev>
References: <204761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204761#issuecomment-1340049735
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if that is intentional and trust worthy then we should move it

What if upstream is trustworthy but the move is unintentional, which is what appears to have happened here? According to the linked issue, [the maintainer says](https://github.com/sharkdp/fd/issues/1184#issuecomment-1328180602) that the tag should be pointing to https://github.com/sharkdp/fd/commit/f6e74407e80a5563a9e4d0530371aed281e05838 (and it moved to something more recent by mistake). So that's the ref I've used in the nix code.

I am happy to rewrite this to use the tag, I just want to make sure that we're both clear on the situation first.
