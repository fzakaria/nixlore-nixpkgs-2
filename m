From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma: 5.25.3 -> 5.25.4
Date: Wed, 03 Aug 2022 23:23:32 +0000
Message-ID: <184934.c1204577766@nixpkgs.nixlore.dev>
In-Reply-To: <184934@nixpkgs.nixlore.dev>
References: <184934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184934#issuecomment-1204577766
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, having several packages marked as broken on the old Qt versions (to avoid having to rebuild them) is fine, my question is how/why these became the non-scoped/global aliases, while before it was the working set. This may give issues to anyone trying to install from the global aliases, instead of from the `plasma5Packages` or `libsForQt5` scopes (as done from the desktops module). Anyway, this is building and working for daily usage, so I think we can merge and try to fix this in another PR
