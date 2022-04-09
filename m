From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.18.1 -> 0.18.2
Date: Sat, 09 Apr 2022 14:10:16 +0000
Message-ID: <162504.c1094040233@nixpkgs.nixlore.dev>
In-Reply-To: <162504@nixpkgs.nixlore.dev>
References: <162504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162504#issuecomment-1094040233
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It runs but it does not report its proper version.
> 
> ```
> $ ./results/step-ca/bin/step-ca -v
> Smallstep CA/0000000-dev (linux/amd64)
> Release Date: 2022-03-06 22:42 UTC
> ```
> 
> There is [some additional ldflags](https://github.com/smallstep/certificates/blob/v0.18.2/Makefile#L88) to pass to Go build.

I guess this can be fixed in a new pr if someone cares
