From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] shadow: 4.8 -> 4.8.1
Date: Mon, 09 Nov 2020 08:49:14 +0000
Message-ID: <102992.c723864750@nixpkgs.nixlore.dev>
In-Reply-To: <102992@nixpkgs.nixlore.dev>
References: <102992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102992#issuecomment-723864750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Hydra is not picking up on the new build timeout for GHC, blocking staging-20.09. A mass rebuild may be exactly what we need, so we get a new hash, therefore a new "Build" and possibly an increased timeout.

See also https://github.com/NixOS/hydra/issues/830
and https://hydra.nixos.org/build/129420286
