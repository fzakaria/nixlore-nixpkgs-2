From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs:octaveFull: darwin fixes
Date: Sun, 25 Jul 2021 21:38:05 +0000
Message-ID: <131379.c886261142@nixpkgs.nixlore.dev>
In-Reply-To: <131379@nixpkgs.nixlore.dev>
References: <131379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131379#issuecomment-886261142
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@graham33 Thanks for taking a look!  I agree that it's strange that the x86_64 version of clang is so much older. I presume that there's already an issue to look at uplifting the compiler version?

In any case, I agree that adding the flag with the condition `stdenv.isDarwin && stdenv.isAarch64` seems like the right thing to do for the moment.  I suppose the 'proper' way to do it would be to check the version of `clang` that's being used as the conditional, but I think the former is fine for now if you agree?

Thanks!
