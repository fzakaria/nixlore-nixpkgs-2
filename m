From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: set service type to `notify`"
Date: Sat, 22 Jul 2023 14:35:15 +0000
Message-ID: <244843.c1646597263@nixpkgs.nixlore.dev>
In-Reply-To: <244843@nixpkgs.nixlore.dev>
References: <244843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244843#issuecomment-1646597263
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting @RaitoBezarius from #244840

> We made the decision in the past to share Gitea and Forgejo codebase [...]

I guess we could reconsider that.
I am not against separating them.
If anything, probably slightly in favor of doing so.

But it would lower the [Bus factor](https://en.wikipedia.org/wiki/Bus_factor) slightly.

cc @urandom2 @bendlas
