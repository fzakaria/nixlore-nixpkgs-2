From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Wed, 01 Jun 2022 04:03:21 +0000
Message-ID: <173498.c1143092391@nixpkgs.nixlore.dev>
In-Reply-To: <173498@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1143092391
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm up for it. A call or something would be good rather than an email chain
to avoid miscommunications and speed things along.

I'll be the first to admit that I really don't like how `libtool` handles
the flagspecs currently, and would really benefit from some help on
resolving it.

The biggest issue is honestly that I'm one person, and `libtool` patches
honestly just gets tested on my collection of VMs. I have Hydra building
which was a huge help, but no VMs there. Having more environments to run on
would be a life saver.

I have an idea of how I'd like libtool to handle this issue, but getting
there is daunting with the infrastructure I have set up currently.

If anyone could help make new tests as Hydra flake jobs that would even be
an enormous help. The existing test suite concerns me quite a bit, tons of
"remove this in 2009" with no further explanation floating around the
comments, and after driving it for the last six months I'm not convinced
that it's trustworthy; a lot of them seem to operate under the assumption
of FHS which is not ideal for today's containerized approaches. Having
Hydra jobs that just use libtool as a dependency to build something would
be significantly more useful.

On Tue, May 31, 2022, 10:02 PM John Ericson ***@***.***>
wrote:

> Having interacted with some of the LLVM people there and you all, I would
> be happy to convene some meeting and hash out how things *ought* to work,
> if this a case of everyone hacking around each other.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1143066548>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYRVDATWV6ORRSGRDRTVM3HF3ANCNFSM5WIUDRZQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
