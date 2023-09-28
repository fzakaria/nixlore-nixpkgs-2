From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Thu, 28 Sep 2023 12:30:53 +0000
Message-ID: <247401.c1739067087@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1739067087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I have a patch, but I won’t be able to test it until this evening.

No worries, it's not super time-pressing, the glibc update landed yesterday in staging, so until it'll hit `master`, it'll take a week at least I think.

> They check the return value of fopen for nil, which can be trivially replaced by guard let to conditionally unwrap the optional.

Yeah I wasn't sure what the easiest fix would be (I've heard that Swift seems to be a decent language, but I've never tried it out so far). Would be cool if you could submit this to upstream as well then :)
