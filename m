From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: rename fixDarwinDylibNames override
Date: Fri, 04 Sep 2020 15:23:29 +0000
Message-ID: <96982.c687217336@nixpkgs.nixlore.dev>
In-Reply-To: <96982@nixpkgs.nixlore.dev>
References: <96982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96982#issuecomment-687217336
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According the comment, we might be able to remove the whole `postInstall` and `fixDarwinDylibNames`.

That would be better. I don't have a Darwin machine to check, maybe @graham33 could? Still, these changes look reasonable to me, and I'm fine with merging them if they fix the problem.
