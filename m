From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static overlay for `fmt` is broken
Date: Sun, 27 Sep 2020 09:33:34 +0000
Message-ID: <98778.c699611106@nixpkgs.nixlore.dev>
In-Reply-To: <98778@nixpkgs.nixlore.dev>
References: <98778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98778#issuecomment-699611106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that clarifies!

Indeed, it seems I added `pkgsStatic` support at the time, but it was broken directly when `staging-next` was merged into `master`. Fixed with 759a2815ec5b6fddb10c637fceec0f1eba88449a and backported to 20.09.
