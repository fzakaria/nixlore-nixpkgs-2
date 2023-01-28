From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: revert to 1.15.1
Date: Sat, 28 Jan 2023 10:13:48 +0000
Message-ID: <212961.c1407366100@nixpkgs.nixlore.dev>
In-Reply-To: <212961@nixpkgs.nixlore.dev>
References: <212961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212961#issuecomment-1407366100
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank While the package is not restricted to `x86_64-linux` it may in practice almost exclusively be used on `x86_64-linux`. The actual use cases is mostly to provide support for Intel OmniPath interfaces (@bzizou correct if I am wrong).

@bzizou I agree that the problem should be solved upstream. IMHO openmpi should work with its default settings and not cause segfaults. Right now `libfabric` leaves mpi4py in broken state.

What is the suggestion to fix it?
