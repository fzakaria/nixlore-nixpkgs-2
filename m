From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.sqlalchemy-continuum fails build/tests: = 1 failed, 9 passed, ...
Date: Sun, 19 Sep 2021 18:23:28 +0000
Message-ID: <138390.c922515763@nixpkgs.nixlore.dev>
In-Reply-To: <138390@nixpkgs.nixlore.dev>
References: <138390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138390#issuecomment-922515763
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there is no good solution to this problem. sqlalchemy-continuum is incompatible with sqlalchemy 1.4 https://github.com/kvesteri/sqlalchemy-continuum/issues/255 but ihatemoney still depends on it (I contacted upstream about it). Since ihatemoney is a leaf package, it's possible to override it to use sqlalchemy 1.3. I'll try to make a PR in this direction soon.
