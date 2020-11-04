From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Wed, 04 Nov 2020 12:09:40 +0000
Message-ID: <102347.c721695251@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-721695251
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Checking the closure of my own system, the only application I have that is pulling in Qt 5.14 is `ktorrent`. The only part that is pulling in 5.12 is `qtvirtualkeyboard`.~

Maybe `ktorrent` can work with 5.15, I can't recall whether we checked it. Regardless, it functions. Yes, it may pull in a whole extra Qt, but if that is what needed to make it function from our side, then I think that is acceptable. Of course, if, with minor work, we could make it work with 5.15, we should.

~I don't know about `qtvirtualkeyboard`, I hope that could be switched to 5.15.~

edit: I was checking only qtbase, not the other libs.
