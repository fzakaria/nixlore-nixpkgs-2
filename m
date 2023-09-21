From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: cpu.amd.updateMicrocode has reference to bsdtar without requiring it
Date: Thu, 21 Sep 2023 06:51:22 +0000
Message-ID: <256429.c1728956185@nixpkgs.nixlore.dev>
In-Reply-To: <256429@nixpkgs.nixlore.dev>
References: <256429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256429#issuecomment-1728956185
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/256446

Cross-compilation to x86_64-linux is rare and AFAIK the microcode is only useful on those systems so that's why this was missed.
