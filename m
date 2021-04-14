From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 15:11:45 +0000
Message-ID: <119376.c819595783@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819595783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about reading it from `/proc/<pid>/maps` instead?

~That should work.~ If you decide to implement it, let me know and I'll test it on NixOS.
But again, we can easily add a patch if it's too much work.

EDIT: Actually, that wouldn't work for people who use Nix on macOS.
