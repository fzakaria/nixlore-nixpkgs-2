From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: Accept hardcoded /tmp
Date: Wed, 09 Sep 2020 17:55:21 +0000
Message-ID: <97519.c689722326@nixpkgs.nixlore.dev>
In-Reply-To: <97519@nixpkgs.nixlore.dev>
References: <97519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97519#issuecomment-689722326
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since some usages are in const strings in C files that seems like too much
work.

On Wed, Sep 9, 2020, 19:42 Jon <notifications@github.com> wrote:

> I think the more proper fix would be to patch usages of /tmp to point to
> $TMPDIR
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/97519#issuecomment-689715768>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAS7M4XPARCS3Y7FB4P6VO3SE65A5ANCNFSM4RBUQYEQ>
> .
>
