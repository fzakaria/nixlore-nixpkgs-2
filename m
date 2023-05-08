From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Mon, 08 May 2023 07:19:15 +0000
Message-ID: <229159.c1537877566@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#issuecomment-1537877566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think it's nicer to actually opt-in to automatic local DB creation, especially if this was added after the module already existed (and was used). But let's defer the discussion, right now there's actually way too much personal stuff happening on my end already, so I don't have much time for that (or filing large fixup PRs like I did before last release) and also, time of branch-off is slowly approaching.

As @RaitoBezarius has said, let's minimize breakages, so I'd highly appreciate if you could file a PR that makes `createLocally` opt-in. The change to `mysql`'s `createLocally` (i.e. switching to unix-socket auth) is fine IMHO.
