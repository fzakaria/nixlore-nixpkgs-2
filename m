From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2022-10-22 -> 2022-11-24
Date: Thu, 24 Nov 2022 21:52:12 +0000
Message-ID: <202660.c1326856152@nixpkgs.nixlore.dev>
In-Reply-To: <202660@nixpkgs.nixlore.dev>
References: <202660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202660#issuecomment-1326856152
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad that patch finally got merged... It's been working well for a while now for me, and it was annoying that the NixOS hydra wasn't working well. Thanks for maintaining hydra so diligently NickCao!

Too bad ofborg still isn't working well, looking at NixOS hydra I am not seeing any issues whatsoever, very strange:

- https://hydra.nixos.org/job/nixpkgs/trunk/hydra_unstable.aarch64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/hydra_unstable.x86_64-linux

Result of `nixpkgs-review pr 202660` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hydra_unstable
