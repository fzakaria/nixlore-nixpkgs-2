From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libharu: 2.4.0 -> 2.4.3
Date: Sat, 22 Oct 2022 05:49:53 +0000
Message-ID: <196599.c1287639428@nixpkgs.nixlore.dev>
In-Reply-To: <196599@nixpkgs.nixlore.dev>
References: <196599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196599#issuecomment-1287639428
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196599` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- fileshelter
- gawk-with-extensions
- gawkextlib.haru
- saga
- wt (wt4)
- wt3

  12 packages built:

- blender
- blender-hip
- emboss
- hyp2mat
- libharu
- openems
- python310Packages.bpycv
- python310Packages.python-csxcad
- python310Packages.python-openems
- python39Packages.bpycv
- python39Packages.python-csxcad
- python39Packages.python-openems

`wt` is failing to build and is a dep of others. Investigating.
