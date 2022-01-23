From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 19:48:41 +0000
Message-ID: <151902.c1019554429@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019554429
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'm waiting for this to land. Electron works under XWayland, and there are other override mechanisms, so the only argument in favor of keeping sway_1_6 is to enable users to choose a third workaround mechanism as opposed to one of two others. Given the added maintenance cost, I can't find the value.

Agreed, my impression is having multiple explicit versions of packages really should be limited to packages with explicit versions that are often pinned such as programming languages/runtimes and databases i.e it's a configuration supported by upstream. If someone really needs to hold back a package completely there are methods for using overlays in their Nix config. I would rather see those methods become better documented and used more frequently than for the nixpkgs repository to accumulate more and more workarounds.
