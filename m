From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Wed, 09 Nov 2022 14:31:12 +0000
Message-ID: <199910.c1308853219@nixpkgs.nixlore.dev>
In-Reply-To: <199910@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#issuecomment-1308853219
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review output (build logs got garbagecollected): https://gist.github.com/SomeoneSerge/6000cbe32f237de394f8a575767c87cb

- [x] aeppl 5 days ago https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.aeppl.x86_64-linux
- [x] aesara last rebuild 5 days ago, successful: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.aesara.x86_64-linux
- [ ] qiskit already had broken dependencies: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.qiskit.x86_64-linux
- [ ] dask-yarn had been broken: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.dask-yarn.x86_64-linux
- [ ] ...
- [x] PyMC has been succeeding for the last 5 days, except 1 day of the broken tensorboard dependency (maybe it'll succeed after rebasing on master): https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.pymc.x86_64-linux

---

...I think we can adjust the `checkPhase` and merge
