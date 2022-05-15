From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.4 -> 0.8.5
Date: Sun, 15 May 2022 10:54:05 +0000
Message-ID: <172988.c1126907951@nixpkgs.nixlore.dev>
In-Reply-To: <172988@nixpkgs.nixlore.dev>
References: <172988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172988#issuecomment-1126907951
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The shorthand is only for postgresql based deployments, not suitable for sqlite ones.
> 
> In recent discussion in #dendrite:matrix.org, upstream said PostgreSQL is now recommended by default. Should I change it accordingly?

I would personally recommend using PostgreSQL for even small scale deployments too, but this would be a breaking changes and we have to offer a migration path.
