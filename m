From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-28
Date: Wed, 02 Aug 2023 07:26:49 +0000
Message-ID: <245935.c1661653415@nixpkgs.nixlore.dev>
In-Reply-To: <245935@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935#issuecomment-1661653415
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, so
- ~(a)~ two numpy versions: probably not good; I suspect we'd end up with some python packages transitively depending on both versions  (I see combining scipy+numba at a quick glance)
- (b) downgrade numpy: I don't expect that to be good either
- (c) unstable numba version?  We're calling it "nixos-unstable" after all.  It should be better than a broken package, whether marked so or not.
