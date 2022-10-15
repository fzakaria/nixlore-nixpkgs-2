From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcdnum: 17-01-15 -> 18-00-00
Date: Sat, 15 Oct 2022 12:34:50 +0000
Message-ID: <192581.c1279736849@nixpkgs.nixlore.dev>
In-Reply-To: <192581@nixpkgs.nixlore.dev>
References: <192581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192581#issuecomment-1279736849
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: It has nothing to do with the choice of builtin / native LLVM. I switch to the builtin LLVM (by specifying `-Dbuiltin_llvm=ON` and remove llvm from `buildInputs`), and the same error occurs after hours of build on my Android phone.

I'm going to file an issue to the upstream when I have time.
