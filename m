From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 20:33:41 +0000
Message-ID: <156808.c1022579170@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1022579170
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the packages that explicitly depend on `jaxlib` in their `setup.py`: IIUC the alternative to patches is to move `jaxlib` from `propagatedBuildInputs` to `buildInputs`? That seems sufficient to satisfy `setup.py` requirements, have imports checks and tests pass for the package itself - while still not propagating `jaxlib` to the dependent packages?
