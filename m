From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Fri, 02 Sep 2022 00:22:49 +0000
Message-ID: <189176.c1234936244@nixpkgs.nixlore.dev>
In-Reply-To: <189176@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#issuecomment-1234936244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that I made some fucky wuckies. I will update the commits tomorrow, after I slept, when I'm not likely to make stupid mistakes.
* the commit message of [530c5ef](https://github.com/NixOS/nixpkgs/pull/189176/commits/530c5ef440dba7d2a42d5c10babc38f080f86d31) uses `types.string` instead of `types.str`
* commit [5a90020](https://github.com/NixOS/nixpkgs/pull/189176/commits/5a90020451b7f5d8c0bbc6314cb1f43b4c73a26f) should be using `types.ints.positive` instead of just `types.int`
