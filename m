From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Sun, 15 Aug 2021 16:34:15 +0000
Message-ID: <134215.c899078705@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899078705
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does everyone think about the relaxation of dangling symlinks? It could be argued that in some cases it defers failure, therefore breaks a fail-early expectation. But I am guessing that it fixes more failing builds than it lengthens. In any case, I can be convinced of the opposite. But the added clarity of error messages is dearly needed.
