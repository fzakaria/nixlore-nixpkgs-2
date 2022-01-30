From: "rsteube" <rsteube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: init at 0.8.5
Date: Sun, 30 Jan 2022 14:59:33 +0000
Message-ID: <156917.c1025161125@nixpkgs.nixlore.dev>
In-Reply-To: <156917@nixpkgs.nixlore.dev>
References: <156917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156917#issuecomment-1025161125
X-GitHub-Login: rsteube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mredaelli removed the [git dependency](https://github.com/rsteube/carapace-bin/pull/869/files) mentioned by @tomberek.
Would be good to build this with the `release` [tag](https://www.digitalocean.com/community/tutorials/customizing-go-binaries-with-build-tags) which is an optimized build that keeps static completion overhead to ~5-9ms (only calls the `init()` function of the relevant completer).
Also, not sure how nix builds this but only the binary under `cmd/carapace` is relevant. The rest are just some crude utility tools.
