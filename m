From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: link libc++abi on Darwin
Date: Sun, 09 Jul 2023 01:36:05 +0000
Message-ID: <242283.c1627567016@nixpkgs.nixlore.dev>
In-Reply-To: <242283@nixpkgs.nixlore.dev>
References: <242283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242283#issuecomment-1627567016
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't able to find on Hydra an obvious error message. Would you mind adding what it was here for future reference?

Sorry about that. I was mistaken re: Hydra. The failures were timeouts. I encountered an error with missing symbols due to libc++abi and assumed that was the issue. I’ll be more careful about making assumptions in the future.

I did try to reproduce the failure to get a stack trace, but now I can’t reproduce it with clang 11. It must have been an issue when using clang 16. 😑
