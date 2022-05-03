From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Tue, 03 May 2022 02:07:40 +0000
Message-ID: <171270.c1115547332@nixpkgs.nixlore.dev>
In-Reply-To: <171270@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#issuecomment-1115547332
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/171146 says why this happens, fwiw. 

I'm short, this is what propagatedNativeBuildInputs does, basically :), it's known and intentional.  I think there's a sort of mismatch between the wider/common use of nativeBuildInputs and buildInputs elsewhere (as stages of a cross) in nixpkgs and the way python packaging does things?  Anyway. 

This seems fine, the ways it might be rough/go wrong I'd expect to cause failures, haha.

Thanks!  This closes that linked issue, sorry I ran out of steam after figuring out (/remembering) that stuff.
