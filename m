From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Enable riscv64-linux
Date: Wed, 16 Jun 2021 22:27:40 +0000
Message-ID: <126393.c862771505@nixpkgs.nixlore.dev>
In-Reply-To: <126393@nixpkgs.nixlore.dev>
References: <126393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126393#issuecomment-862771505
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You dropped 590be3fae35d134fae156c60dc3a21d7933f8914, is that on purpose?

Yes, because that's not necessary for a successful build. I added the Makefile just to fix the top-level `clean` target.
