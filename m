From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlistsvg: init at 1.0.2
Date: Mon, 11 Sep 2023 00:42:53 +0000
Message-ID: <247433.c1712996007@nixpkgs.nixlore.dev>
In-Reply-To: <247433@nixpkgs.nixlore.dev>
References: <247433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247433#issuecomment-1712996007
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I'm able to resolve a lock for 1.0.2, but not for the master branch. Neither with node 18 nor 20. Any older node in nixpkgs is marked vulnerable.

Their CI, which last ran four months ago, used node 14 and managed to install the deps.

I don't think I can merge a lock which only applies to an old version tag...
