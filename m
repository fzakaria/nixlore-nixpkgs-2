From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Sun, 15 May 2022 19:03:58 +0000
Message-ID: <167947.c1126997583@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#issuecomment-1126997583
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured users of this function would anticipate breaking changes, as Flakes are clearly advertised to be experimental.
I do not think preemptively removing it is particularly productive, but I respect that other maintainers don't want to be responsible for this code.

https://github.com/NixOS/rfcs/pull/82 has been mentioned as a solution in the other thread. I've offered to shepherd it some time ago. If you're interested, please join.
