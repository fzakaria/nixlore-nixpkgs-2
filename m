From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 23:06:50 +0000
Message-ID: <199243.c1302774504@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302774504
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq should users of the currently failing derivations wait until the respective maintainers update their dependencies to support ARM, and then wait a little longer while nixpkgs maintainers provide respective PRs for every individual failing package? The issue with `sys` must be bothering all MacOS ARM users since November 2020 and two years later nixpkgs master still doesn't have it fixed for many Go packages. Infra tooling like `kubeval` are currently not supported in dev environments on newer Macs. Upstream fixing can be happening in parallel to unblocking currently failing infra tooling needed on MacOS. The hook can safely be deprecated for updated upstream packages  when they get updated.
