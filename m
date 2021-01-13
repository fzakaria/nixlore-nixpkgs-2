From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: kubernetes: 1.19.5 -> 1.20.1
Date: Wed, 13 Jan 2021 13:40:41 +0000
Message-ID: <109275.c759454887@nixpkgs.nixlore.dev>
In-Reply-To: <109275@nixpkgs.nixlore.dev>
References: <109275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109275#issuecomment-759454887
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I haven't read the 1.20-release notes yet, and thus I don't know whether there's something breaking in there we should include in the NixOS release notes. 

Also, we should ensure that the kubernetes nixos-tests pass. I tried running them locally against your branch: `nix-build ./nixos/release.nix -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode`, initial attempts failed.

Please ensure that tests run clean before merging :)
