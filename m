From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newer kernels (6.1.53, 6.5.3, probably more) break NFSv4 mounts
Date: Fri, 29 Sep 2023 07:38:24 +0000
Message-ID: <257188.c1740445793@nixpkgs.nixlore.dev>
In-Reply-To: <257188@nixpkgs.nixlore.dev>
References: <257188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257188#issuecomment-1740445793
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the same Gentoo bug report this patch is supposed to fix it:
>
> https://www.spinics.net/lists/linux-fsdevel/msg249428.html
>
> But it doesn't seem to be merged in 6.1.54 and I'm unsure of upstream's plans to backport it.

That patch is part of linux 6.1.55 (https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=v6.1.55&id=978b86fbdb2acf69a3630931f0c4f07a30734f2f) which is in NixOS 23.05 now.
