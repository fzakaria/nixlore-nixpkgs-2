From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: expand the steaming pile of unsandboxable tests
Date: Mon, 13 Feb 2023 10:27:42 +0000
Message-ID: <211896.c1427696371@nixpkgs.nixlore.dev>
In-Reply-To: <211896@nixpkgs.nixlore.dev>
References: <211896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211896#issuecomment-1427696371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Funnily enough, this has nothing to do with flakiness. _It's a kernel bug!_
> 
> See https://utcc.utoronto.ca/~cks/space/blog/linux/KernelBindBugIn6016 (thanks vcunat for pointing this out).

Ah, that explains why I couldn't reproduce OfBorg's failure.  None of my machines run 6.x kernels yet.
