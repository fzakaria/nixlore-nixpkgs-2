From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 25 Dec 2022 16:34:53 +0000
Message-ID: <201859.c1364707026@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1364707026
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we either implement a bootstrap chain like pypy2 (binary) -> pypy2 -> pypy3 or drop it.

I tried to do this with the `pypy2_prebuilt`, but it didn't work and also it is only available for `x86_64-linux` right now. Probably some more work is needed so we can bootstrap `pypy` from `pypy` itself.
