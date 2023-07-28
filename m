From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Fri, 28 Jul 2023 16:37:40 +0000
Message-ID: <233765.c1655982444@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1655982444
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have version and src overwritten. I have my patched branch pinned. I will check if updating xfsprogs solves it.

28 Jul 2023 16:24:44 Sergei Trofimovich ***@***.***>:

> 
> *git* suggests you are not using *xfsprogs* derivation as is. Could it be you are using *git* checkout of *xfsprogs* and need a few extra depends to generate build system files that are normally present in release tarball?
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1655781496], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ACBIVGX54FCRZ2XNE2MBUNLXSPDSXANCNFSM6AAAAAAYM7AATY].
> You are receiving this because you commented.[Tracking image][https://github.com/notifications/beacon/ACBIVGSVQWT4MOT6JKQDOWDXSPDSXA5CNFSM6AAAAAAYM7AAT2WGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTTCWE4HQ.gif]
>
