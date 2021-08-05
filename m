From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove unnecessary parentheses
Date: Thu, 05 Aug 2021 14:18:11 +0000
Message-ID: <132787.c893497742@nixpkgs.nixlore.dev>
In-Reply-To: <132787@nixpkgs.nixlore.dev>
References: <132787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132787#issuecomment-893497742
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They entire docs are written with bash like shells in mind. You will find many more cases where fish does not work.

I get it, I'm not saying we should try to support POSIX incompatibile shells. But this is a fairly simple change that ~~does no harm to other users~~.

EDIT: OK I get it, this uses subshells so it doesn't change current directory. But aside from this there's no particular difference.
