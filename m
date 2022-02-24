From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Thu, 24 Feb 2022 07:40:26 +0000
Message-ID: <161005.c1049576321@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1049576321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The motivation for this change is to have emacs/generic.nix honor the systemdSupport and dbusSupport attrs, like many other nixpkgs expressions do.
> 
> I understand what the effect is, but what is the motivation? What makes you want to add these?

Because I compile emacs without linking to systemd or dbus, and I use nixpkgs to do so.

I'm sure the facts in the previous sentence were already obvious to you, so clearly I have misunderstood your question, and its relevance to the merge decision.

Perhaps you will find [this comment](https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1047268404) and the [commit message for #160972](https://github.com/NixOS/nixpkgs/pull/160972/commits/07bedf0159b59b636b8e42e1d0ae05f3d9b31b59) to be interesting?
