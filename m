From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Wed, 22 Dec 2021 06:03:39 +0000
Message-ID: <151484.r838095119@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#pullrequestreview-838095119
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok both the upstream patch and the PR to pick it up look good to me: while it is still not behaving the same as apple's `uname`, it does resolve the issue it sets out to solve, and the implementation is in line with an old implementation of apple's `uname`.

Reviewed-by: uri-canva <uri-canva@users.noreply.github.com>
