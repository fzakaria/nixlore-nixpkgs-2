From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 26 Oct 2021 03:20:35 +0000
Message-ID: <126411.c951522412@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-951522412
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just one more data point for LLVM 13
rust 1.56 uses LLVM 13 and IIRC LLVM 13 is broken with darwin.
(rust 1.56 was just released, so there is still a bit of time).
Perhaps the best thing will be to just use rust 1.55 for darwin until llvm 13 is ready.
