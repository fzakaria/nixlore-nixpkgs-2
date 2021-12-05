From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: Pass --curses=no for terse logs
Date: Sun, 05 Dec 2021 00:29:03 +0000
Message-ID: <148605.r823338912@nixpkgs.nixlore.dev>
In-Reply-To: <148605@nixpkgs.nixlore.dev>
References: <148605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148605#pullrequestreview-823338912
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good, verified that the flag existed back in `0.27` so that `buildBazelPackage` keeps working for people who override the version of bazel being used https://docs.bazel.build/versions/0.27.0/command-line-reference.html#flag--curses.

Reviewed-by: uri-canva <uri-canva@users.noreply.github.com>
