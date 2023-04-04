From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: add update script
Date: Tue, 04 Apr 2023 13:28:43 +0000
Message-ID: <224650.r1370987659@nixpkgs.nixlore.dev>
In-Reply-To: <224650@nixpkgs.nixlore.dev>
References: <224650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224650#pullrequestreview-1370987659
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
╰─λ nix-shell maintainers/scripts/update.nix --argstr package vulkan-headers
this derivation will be built:
  /nix/store/7gkmd8az8xspss18w95vylnpr09rfg3b-packages.json.drv
building '/nix/store/7gkmd8az8xspss18w95vylnpr09rfg3b-packages.json.drv'...

Going to be running update for following packages:
 - vulkan-headers-1.3.239.0

Press Enter key to continue...

Running update for:
 - vulkan-headers-1.3.239.0: UPDATING ...
 - vulkan-headers-1.3.239.0: DONE.

Packages updated!
```

I can see it created all the required 10 commits. Properly bumping the version and the srcs' hashes.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
