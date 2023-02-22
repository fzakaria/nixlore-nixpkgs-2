From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkCoqDerivation: findlib is an optional input
Date: Wed, 22 Feb 2023 12:16:00 +0000
Message-ID: <214143.c1439923546@nixpkgs.nixlore.dev>
In-Reply-To: <214143@nixpkgs.nixlore.dev>
References: <214143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214143#issuecomment-1439923546
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve just updated this PR to implement the following fix for `graph-theory`: `coq-elpi` now propagates its `findlib` input. Does it make sense?
