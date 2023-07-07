From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guile-fibers: improve build
Date: Fri, 07 Jul 2023 11:39:49 +0000
Message-ID: <188250.c1625285150@nixpkgs.nixlore.dev>
In-Reply-To: <188250@nixpkgs.nixlore.dev>
References: <188250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188250#issuecomment-1625285150
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided not to init the `guile-goblins` package after all since my recipe wasn't very clean, and making it clean would require some kind of `guile3.withPackages` construct that I am too lazy to write.

The other commits should be OK though.
