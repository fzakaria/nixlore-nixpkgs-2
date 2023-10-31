From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: taskell-1.11.4
Date: Tue, 31 Oct 2023 04:37:51 +0000
Message-ID: <250372.c1786434416@nixpkgs.nixlore.dev>
In-Reply-To: <250372@nixpkgs.nixlore.dev>
References: <250372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250372#issuecomment-1786434416
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the underlying issue here is that `taskell` doesn't work with new versions of `brick` https://github.com/smallhadroncollider/taskell/issues/125, and old versions of `brick` no longer compile.

We'd be happy to accept a PR fixing either of these problems.
