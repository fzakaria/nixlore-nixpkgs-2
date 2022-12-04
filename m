From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-opencl-runtime: "Output limit exceeded" on Hydra
Date: Sun, 04 Dec 2022 01:17:08 +0000
Message-ID: <203949.c1336294017@nixpkgs.nixlore.dev>
In-Reply-To: <203949@nixpkgs.nixlore.dev>
References: <203949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203949#issuecomment-1336294017
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``rocm-llvm`` with ``clang-tools-extra`` exceeds 3GiB.
The above PR should fix this by reverting the commit adding it.
