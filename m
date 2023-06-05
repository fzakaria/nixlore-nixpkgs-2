From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: wrap binaries to add correct PATH
Date: Mon, 05 Jun 2023 20:53:05 +0000
Message-ID: <216666.c1577458398@nixpkgs.nixlore.dev>
In-Reply-To: <216666@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666#issuecomment-1577458398
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, doesn't texlive depend on ghostscript already?

I suppose this can work in a pinch, but it should definitely be revised to depend directly on `dvips`. Passing an empty combine is almost always wrong – either wasteful (the required package can be used directly) or broken (e.g. because of missing fonts).
