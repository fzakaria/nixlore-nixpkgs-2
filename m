From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 21:04:07 +0000
Message-ID: <101367.c714761221@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714761221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can easily avoid flakes by using `nix build -f . zoom-us` instead. Flakes are experimental and I would say they should be avoided for now.

Hmm I see, but what about `nix profile`? It won't accept `-f.` so it seems.

Just because something is experimental doesn't mean we can't at least explain better a tiny detail to users of this experimental feature. We've had contributions before to `nixos-rebuild` which included flakes support, and this is what helps adopting such an experimental feature.

Besides, what is the worst thing that could happen? If at some point the flakes syntax would change, we'd only have to slightly update that message, and the price is 0 rebuilds, just as it is today. Please note @xfix that nothing in the new message's text recommends using flakes.
