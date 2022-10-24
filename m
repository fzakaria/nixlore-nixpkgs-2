From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Mon, 24 Oct 2022 03:29:27 +0000
Message-ID: <197295.c1288365567@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288365567
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we actually need this? I'm pretty sure it's enabled by default, and one of my systems is running it with the current nixpkgs kernel.

well, i did need it on a 3800x (both building as either builtin or kmod and params to enable by default)

AFAIK on the vanilla kernels it isn't builtin but as fufexan mentions it has been builtin the ~xen~ _xanmod_ kernels for a while.

(I am mostly on vanilla or hardened)
