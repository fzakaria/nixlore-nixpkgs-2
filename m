From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 24 Jul 2024 08:29:05 +0000
Message-ID: <251687.c2247215880@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-2247215880
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess that if the file name stays the same doing a git log by path would easily find the removal commit again, but in this case for the package the path isn't the same so one wouldn't stumble on the old package by chance so one wouldn't notice it's a re-add and try to compare with the old package (although to be fair it's different enough that it probably wouldn't be of any help)

For the module git log would yield the removal and old commits, at which point I think being explicit that it's a full rewrite that has nothing to do with the old version is also helpful.
(... and actually now I think about it even if the content was close I'd do something like a revert first and then add whatever fix is needed as a separate commit, so it's also mentioning that it's a re-add indirectly...)

Anyway, in general I'd rather be more verbose than not enough in commit messages -- if what was in commit messages wasn't enough one can always find the PR, but the first place I look is commit messages and if that has enough information I'll be more than happy to not have to open firefox.
So back to square one, sorry for being insistent but if you still want me to reword if as a new module I'll do that later tonight, just say. I don't have to agree if that helps get the module merged :)
