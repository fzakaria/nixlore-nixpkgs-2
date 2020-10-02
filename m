From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix redirected urls
Date: Fri, 02 Oct 2020 16:00:08 +0000
Message-ID: <99369.r501259729@nixpkgs.nixlore.dev>
In-Reply-To: <99369@nixpkgs.nixlore.dev>
References: <99369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99369#pullrequestreview-501259729
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
nice script :)

was able to run ofborg locally
```
$ nix-instantiate ./nixos/release.nix --option restrict-eval true -I foo=. --arg nixpkgs '{ outPath = ./.; revCount = 0; shortRev = "aabbcc"; }'
warning: dumping very large path (> 256 MiB); this may run out of memory
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/bzhayi9ljcy432z34lj9hlz1n151i2ax-nixos-channel-21.03pre0.aabbcc.drv
/nix/store/mdca90jpg2d8w6k3if565rp3vrd3wllv-options.json.drv
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
