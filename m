From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run pytest tests in parallel for dm-haiku, optax, tensorflow-datasets, flax
Date: Tue, 29 Mar 2022 08:08:42 +0000
Message-ID: <166163.c1081559579@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163#issuecomment-1081559579
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should use `$NIX_BUILD_CORES` instead of `auto`.

We may also add a setup hook to pytest-xdist that sets this, as long as it is possible to disable it again as well.
