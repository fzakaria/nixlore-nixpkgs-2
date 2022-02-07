From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Mon, 07 Feb 2022 17:10:33 +0000
Message-ID: <157455.c1031708091@nixpkgs.nixlore.dev>
In-Reply-To: <157455@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#issuecomment-1031708091
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I suggest you try the commit atop current nixpkgs master as well.

Rebasing reproduced your screenshot instantly and the culprit appears to be #154827 as reverting that commit fixes it, haven't pushed the revert since I can't reproduce this issue on any other dependants of `SDL2_ttf`.
