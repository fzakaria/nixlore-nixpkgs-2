From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmagent: add extraArgs option
Date: Thu, 24 Aug 2023 13:05:58 +0000
Message-ID: <251157.c1691640019@nixpkgs.nixlore.dev>
In-Reply-To: <251157@nixpkgs.nixlore.dev>
References: <251157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251157#issuecomment-1691640019
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind renaming this to `extraArgs`?

I see there are a bunch of modules that also name this kind of option as `extraOptions`, but some other modules have an `extraOptions` which actually appends config (e.g. [`nix.extraOptions`](https://search.nixos.org/options?channel=unstable&show=nix.extraOptions&from=0&size=50&sort=relevance&type=packages&query=nix.extraOptions) and [`services.nbd.server.extraOptions`](https://search.nixos.org/options?channel=unstable&show=services.nbd.server.extraOptions&from=0&size=50&sort=relevance&type=packages&query=services.nbd.server.extraOptions)).

On the other hand, `extraArgs` is (IMO) crystal clear and hard to misinterpret
