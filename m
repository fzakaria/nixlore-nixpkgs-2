From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Mon, 05 Dec 2022 19:06:27 +0000
Message-ID: <204125.c1337989203@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1337989203
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless mesa was directly modified in staging in a way that would conflict, you don't need to rebase; you only need to change the target branch in the PR settings. Staging is master + some extra, you can merge master into that.

Anything that touches mesa will need to rebuild a ton of large packages. It's not as many as I had thought but still enough to warrant staging I think.
