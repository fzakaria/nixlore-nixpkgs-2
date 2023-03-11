From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.fastapi: don't run databases tests
Date: Sat, 11 Mar 2023 17:51:08 +0000
Message-ID: <220703.c1464963192@nixpkgs.nixlore.dev>
In-Reply-To: <220703@nixpkgs.nixlore.dev>
References: <220703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220703#issuecomment-1464963192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I guess. I haven't really looked into other users of `.databases`, but hopefully that can be done independently.

Those will remain broken unless they override SQLAlchemy.
