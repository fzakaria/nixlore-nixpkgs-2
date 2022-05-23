From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 23 May 2022 06:47:50 +0000
Message-ID: <173218.c1134249931@nixpkgs.nixlore.dev>
In-Reply-To: <173218@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#issuecomment-1134249931
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because nix doesn't have a stable enough API yet, so building against latest nix occasionally fails. I prefer hydra not failing to build whever nix is bumped.

It's indeed on 2.8 now.

Feel free to locally override, with the sidenote that it'll inevitably fail to build one day.
