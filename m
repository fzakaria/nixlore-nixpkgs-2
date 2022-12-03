From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-opencl-runtime: "Output limit exceeded" on Hydra
Date: Sat, 03 Dec 2022 03:46:01 +0000
Message-ID: <203949.c1336035627@nixpkgs.nixlore.dev>
In-Reply-To: <203949@nixpkgs.nixlore.dev>
References: <203949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203949#issuecomment-1336035627
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``rocm-llvm`` is built before it, and adding ``clang-tools-extra`` adds I think about 1k new lines or more in the build output.
From what I see, the issue isn't ``rocm-opencl-runtime``, but something to do with how much ``rocm-llvm`` outputs when building.
