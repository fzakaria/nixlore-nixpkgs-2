From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.bismuth: 3.1.3 -> 3.1.4
Date: Fri, 21 Oct 2022 19:38:15 +0000
Message-ID: <195946.c1287364496@nixpkgs.nixlore.dev>
In-Reply-To: <195946@nixpkgs.nixlore.dev>
References: <195946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195946#issuecomment-1287364496
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the proper way to test PRs without rebuilding everything?

I did a fork and applied the commit to my fork, then did a `nix-env -iA libsForQt5.bismuth -f {local nixpkgs repo}` and it is building a ton of stuff and exhausting my 32 GB of RAM.
