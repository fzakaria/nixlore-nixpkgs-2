From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 31 Oct 2022 08:44:55 +0000
Message-ID: <191768.c1296773914@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1296773914
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It won't land in 22.05, but it will be part of 22.11 when it is branched off.

Oof.

> I have never used the module, but happened to upgrade a machine where this module was used. The error I ran into was the removal of `extraOptions` which just tells you that the option doesn't exist – it seems like it is missing a `mkRemovedOptionModule` at the very least.

Oh, the `mkRemovedOptionModule` is my bad for sure, will fix.

> The release notes are quite big, you can't give a step by step guide of course, but I think taking a few paragraphs to give an outline of what was removed in favor of what should be fine. It is also easier to remove superfluous information during release note editing than adding missing information…

That's fair. Okay, I'll try to outline how the migration should be done in a separate PR.
