From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Tue, 02 Feb 2021 09:35:09 +0000
Message-ID: <105573.c771501485@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-771501485
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I was able to fix building bazel on Darwin. And since trying to build bazel-watcher on top of this fix no longer fails with the linker error we have seen before, I am inclined to close this issue.

I'll open a new one for bazel-watcher which now fails with "fatal error: 'deque' file not found" (or alternatively any other standard C++ header).
