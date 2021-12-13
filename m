From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: Pass --curses=no for terse logs
Date: Mon, 13 Dec 2021 01:48:54 +0000
Message-ID: <148605.c992037516@nixpkgs.nixlore.dev>
In-Reply-To: <148605@nixpkgs.nixlore.dev>
References: <148605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148605#issuecomment-992037516
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think changing `buildBazelPackage` triggers enough rebuilds to warrant using staging, at least it wasn't done for the previous times we changed it so I'll go ahead and merge this.
