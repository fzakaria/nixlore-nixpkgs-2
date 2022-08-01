From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Mon, 01 Aug 2022 22:53:39 +0000
Message-ID: <182983.c1201813736@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1201813736
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a very nice improvement, thanks! Reducing the amount of arguments has apparently been a goal for quite a while.

Quick question: in a future where `nixosSystem` no longer accepts `pkgs`, the right way to pass overlays (or the evaluated `pkgs` instance itself)  from the flake would be through `specialArgs`?

It seems consuming overlays is a common usecase, so perhaps an optional `pkgs` argument on `nixosSystem` would still make sense?

Or maybe somehow improving the UX for passing down args? A `nixosSystem` function that only takes `modules` and `args` looks really sweet.
