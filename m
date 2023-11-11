From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Sat, 11 Nov 2023 05:16:31 +0000
Message-ID: <256571.c1806693364@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1806693364
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be fixed now?
Since ``openai-triton`` has it's own custom LLVM now?
Excluding ``torchWithRocm``, which will probably always have ``rocm-llvm``.
