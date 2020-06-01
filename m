From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Mon, 01 Jun 2020 10:05:07 +0000
Message-ID: <89064.c636756210@nixpkgs.nixlore.dev>
In-Reply-To: <89064@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#issuecomment-636756210
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we merge this and rebase me on top of it instead of putting the
burden on you to integrate my changes?

I'm happy to do that

On Mon, Jun 1, 2020, 12:00 Andreas Rammhold <notifications@github.com>
wrote:

> I will happily address all the review comments but I would like you both
> to reconsider merging these two PRs into one.
>
> They both solve different issues and thus should *both* be accepted. We
> should try to avoid scope creep and keep things separated as they make
> logical sense (not purely by looking at the Diff but looking at the actual
> reasoning).
>
> In contrast to #88158 <https://github.com/NixOS/nixpkgs/pull/88158> this
> issue is *not* about early boot netlink messages or DBUS activation. It
> does something similar but with a different goal.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/89064#issuecomment-636753727>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI4LKSTZGNPH5KGS7MTRUN35JANCNFSM4NMTW3RQ>
> .
>
