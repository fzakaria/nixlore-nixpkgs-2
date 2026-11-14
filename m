From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Sat, 14 Nov 2026 20:28:48 +0000
Message-ID: <125260.c6883747597@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-6883747597
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's an open question here, but it looks like the discussion in this issue has dried up. If there's interest in having with-JIT and without-JIT variations, I'd suggest the best way to get a productive discussion would be to create a PR.

Although some of the variants have been removed, I expect the model used by Python, where there are multiple versions, with additional `...Full` and `...FreeThreading` builds, might be a useful model to follow.
