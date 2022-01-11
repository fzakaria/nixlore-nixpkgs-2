From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtsvg fails to build on x86_64-darwin [21.11]
Date: Tue, 11 Jan 2022 09:17:27 +0000
Message-ID: <152902.c1009747388@nixpkgs.nixlore.dev>
In-Reply-To: <152902@nixpkgs.nixlore.dev>
References: <152902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152902#issuecomment-1009747388
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this works if it is the same (zfs?) corruption issue we had in haskellPackages, although you need to get lucky with all dependent packages as well, a corruption can also crop up elsewhere of course.

That being said, I haven’t seen new corruptions in a while, so maybe Graham tried something which resolved it?

> On 11. Jan 2022, at 10:09, Vladimír Čunát ***@***.***> wrote:
> 
> ﻿
> So what... you believe we should just trigger a rebuild, say on libjpeg for x86_64-darwin? (changing the output hash; I see no other way there)
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you were mentioned.
