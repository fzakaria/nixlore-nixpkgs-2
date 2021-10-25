From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Mon, 25 Oct 2021 06:21:06 +0000
Message-ID: <141959.c950568130@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-950568130
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, great idea, but when I set `disallowedReferences` then Nix complains:
```
checking for references to /build/ in /nix/store/fxcin2ismi5z8wpbvbnc65hvc5ldqjax-git-aarch64-unknown-linux-gnu-2.33.0...
error: derivation contains an illegal reference specifier '/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash'
```

That's weird, since nix-store doesn't show the dependency.
Has anyone an idea why Nix complains?
