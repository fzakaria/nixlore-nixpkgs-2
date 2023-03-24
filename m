From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 24 Mar 2023 14:21:10 +0000
Message-ID: <221608.c1482885446@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#issuecomment-1482885446
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Would it make sense to specify the order (pre / in / post, https://en.wikipedia.org/wiki/Tree_traversal) in the documentation?

This should be a depth-first pre-order traversal, just like the `lib.attrsets.collect`. Yes, makes perfect sense.

Should I also add docs for `lib.attrsets.collect` in a separate commit? Also, same for the infinite recursion warning.
