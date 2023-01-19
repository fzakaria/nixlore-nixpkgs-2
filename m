From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Thu, 19 Jan 2023 10:22:26 +0000
Message-ID: <197885.c1396743426@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1396743426
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we make a ``rocmPackages`` attrset similar to ``cudaPackages``?
I'm already looking at mass changes with using ``strictDeps`` and it would be nice to include ``llvmPackages_rocm.<derivation>`` in it since the llvm package for rocm is completely custom.
It might also be nice since we could separate major changes (i.e.: 5.x.x -> 6.x.x) and keep both.
It would also allow us to group different packages into other attrsets to emulate the common rocm layout. (i.e.: rocm-developer-tools, hip-developer-tools, etc)
cc @flakebi @lovesegfault @acowley
