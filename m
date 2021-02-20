From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numba: add setuptools dependency
Date: Sat, 20 Feb 2021 10:31:56 +0000
Message-ID: <112426.c782602838@nixpkgs.nixlore.dev>
In-Reply-To: <112426@nixpkgs.nixlore.dev>
References: <112426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112426#issuecomment-782602838
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setuptools` is a build-time dependency, so you won't be able to detect if the runtime version is missing during the build, unless we remove the `nativeBuildInputs` from `PYTHONPATH`.
