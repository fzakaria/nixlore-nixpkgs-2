From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc cross-compiles from i686 don't support LTO? (efibootmgr fails to cross-compile from i686)
Date: Sat, 30 Oct 2021 22:57:52 +0000
Message-ID: <143901.c955604707@nixpkgs.nixlore.dev>
In-Reply-To: <143901@nixpkgs.nixlore.dev>
References: <143901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143901#issuecomment-955604707
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, usually settings like that affect the target platform. It's possible this was only tested for the native case, so it's a good idea to verify the platform predicate is correct.
