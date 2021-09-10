From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Fri, 10 Sep 2021 19:28:27 +0000
Message-ID: <136926.c917156789@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-917156789
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more generic solution is preferable, not sure how that'd work though. We can't just add llvm to the cross file in general since that would add llvm in the closure for everything. Maybe some hook could be added when llvm is added as a package, that might work? I don't know how that works though.
