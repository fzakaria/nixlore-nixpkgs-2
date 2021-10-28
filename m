From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos manual: nixos-rebuild switch to clear boot entries
Date: Thu, 28 Oct 2021 11:50:49 +0000
Message-ID: <143230.c953770702@nixpkgs.nixlore.dev>
In-Reply-To: <143230@nixpkgs.nixlore.dev>
References: <143230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143230#issuecomment-953770702
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elsewhere someone pointed out that `nix` doesn’t know anything about `nixos`, so it would be a odd inversion of abstractions.

If anything, `nixos-rebuild` should learn about removing old entries.

(In fact, I would prefer that: A way to clean up my boot menu without running a full GC on `/nix/store`).
