From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.node-gyp: local nodejs header files
Date: Tue, 10 Aug 2021 10:43:36 +0000
Message-ID: <133319.c895924506@nixpkgs.nixlore.dev>
In-Reply-To: <133319@nixpkgs.nixlore.dev>
References: <133319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133319#issuecomment-895924506
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this not causing any rebuilds?

@SuperSandro2000, I am also curious. From my understanding, at least the `nodePackages.node-gyp` itself should have been rebuilt. Is there a way to understand what packages depend on this package? I haven't found any dependant on its packages in `nixpkgs`.

I have run `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` and it gave no diff to me. Where should I look at, to learn more about rebuilds logic? Should I look at https://github.com/NixOS/ofborg ?
