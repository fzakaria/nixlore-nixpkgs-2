From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 13 Jan 2023 17:17:08 +0000
Message-ID: <207893.c1382157230@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1382157230
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you describe in a bit more detail what the resolution process at runtime looks like? In particular, what happens when `LD_LIBRARY_PATH` is set.

In principle this approach seems good to me, though I'm slightly worried about maintaining a non-trivial patch to glibc. I wonder if upstream glibc might be interested in this...
