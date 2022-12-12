From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banking: 0.5.1 -> 0.6.0
Date: Mon, 12 Dec 2022 08:17:56 +0000
Message-ID: <205719.c1346066575@nixpkgs.nixlore.dev>
In-Reply-To: <205719@nixpkgs.nixlore.dev>
References: <205719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205719#issuecomment-1346066575
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like in https://gitlab.com/tabos/banking/-/merge_requests/116/diffs sqlitewrapper was brought in-tree, can we just propagate `onetimepad` instead of `pysqlitecipher`?
