From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.nest-asyncio: 1.3.3 -> 1.4.0
Date: Wed, 29 Jul 2020 13:14:38 +0000
Message-ID: <93920.c665656617@nixpkgs.nixlore.dev>
In-Reply-To: <93920@nixpkgs.nixlore.dev>
References: <93920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93920#issuecomment-665656617
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer for the ping. I think this failure is due to a build failure in ``python3Packages.osqp`` which I noticed a few weeks ago in https://github.com/drewrisinger/nur-packages/commit/e874fbdc7222f72dde64e5aa5195039b6b3f7e47. Running bisect then will put out update. The [``qasm2image``](https://github.com/nelimee/qasm2image) package should probably be removed, it's not been maintained or updated to match qiskit at all, no commits in 2 years.
