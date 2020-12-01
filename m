From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm-test-run-misc fails, blocking nixos-unstable(-small)
Date: Tue, 01 Dec 2020 16:01:39 +0000
Message-ID: <105581.c736647064@nixpkgs.nixlore.dev>
In-Reply-To: <105581@nixpkgs.nixlore.dev>
References: <105581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105581#issuecomment-736647064
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, that location looks different with unified cgroups, looking in `/sys/fs/cgroup/cgroup.controllers` looks probably right.

I didn't check `nixos/tests/misc.nix` apparently checks for the presences of the blkio controller :shrug:

Thanks for catching that! Could you file a PR?
