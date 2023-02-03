From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add multiple versions
Date: Fri, 03 Feb 2023 09:30:46 +0000
Message-ID: <214026.c1415469328@nixpkgs.nixlore.dev>
In-Reply-To: <214026@nixpkgs.nixlore.dev>
References: <214026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214026#issuecomment-1415469328
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that yes, we need 1.23. Quoting from https://github.com/NixOS/nixpkgs/issues/213943:

> to have a successful HA cluster upgrade, you need to:
> 
> **Upgrade your server nodes to the latest *patch* version available**. One node at a time.
> [...]
> Latest k3s in NixOS 22.05: https://github.com/NixOS/nixpkgs/blob/0874168639713f547c05947c76124f78441ea46c/pkgs/applications/networking/cluster/k3s/default.nix#L49

However, upstream's latest for that minor version is [v1.23.16+k3s1](https://github.com/k3s-io/k3s/releases/tag/v1.23.16%2Bk3s1).

I can add myself as maintainer to help you after this is merged, and propose the upgrades.
