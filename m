From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Sat, 09 Oct 2021 20:06:50 +0000
Message-ID: <134917.c939355120@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-939355120
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now the only other big consumer of x86_64-linux is the glibc-2.34 jobset, which is in a similar position I expect, so I don't know about their relative priorities... but aarch64-linux seems quite free (and I expect most of the issues to be the same as on x86_64).

Feel free to prioritize binutils. Apart from me being busy I doubt that I'd finish this until freeze since some breaking changes have higher impact that affects quite a number of packages (most notably `SIGSTKSZ` not being const anymore).
