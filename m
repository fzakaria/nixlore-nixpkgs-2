From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Fri, 18 Feb 2022 09:41:48 +0000
Message-ID: <160259.r887046101@nixpkgs.nixlore.dev>
In-Reply-To: <160259@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#pullrequestreview-887046101
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok with the change on `libpsl`

Result of `nixpkgs-review pr 160259` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libpsl

---

As for `--strip-unneeded` it seems safe indeed.
Do we have a rough estimate of size difference (and thus the space that will be saved) compared to `--strip-debug`?

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
