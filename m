From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Wed, 27 Apr 2022 01:47:31 +0000
Message-ID: <170366.c1110442426@nixpkgs.nixlore.dev>
In-Reply-To: <170366@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#issuecomment-1110442426
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated all the hashes and squashed, ~but I'm still having one last issue with `vulkan-extension-layer`~:

```
/nix/store/amq5z1ialh0qawfxbsn2sy768xi34mqb-vulkan-extension-layer-1.3.211.0/nix-support/setup-hook: line 2: XDG_DATA_DIRS: unbound variable
```

EDIT: Disregard this, it was caused by my local shell.nix, I've verified the same behavior in current nixos-unstable.
