From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: separate sources into subdir
Date: Mon, 10 Jul 2023 13:50:40 +0000
Message-ID: <242039.c1629010986@nixpkgs.nixlore.dev>
In-Reply-To: <242039@nixpkgs.nixlore.dev>
References: <242039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242039#issuecomment-1629010986
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing to see any benefit here, to be honest. moving a couple files around clarifies nothing, *real* benefit could by had by 
- splitting out styles into a derivation of their own
- finding a better place for `doc-support/`
- not breaking other docs prs with path changes
- ...

adding a subdirectory does not make the docs or the build system any better. would be nice if it were that easy
