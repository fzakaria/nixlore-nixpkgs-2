From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Sun, 12 Nov 2023 12:00:30 +0000
Message-ID: <256571.c1807105556@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1807105556
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspected with ``nix-tree``.
``openai-triton`` only has one copy of LLVM.
``torch`` has no copies of LLVM.
``torchWithRocm`` only has an indirect copy of LLVM (``rocm-llvm``).
