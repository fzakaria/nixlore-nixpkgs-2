From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcdnum: 17-01-15 -> 18-00-00
Date: Tue, 11 Oct 2022 02:25:40 +0000
Message-ID: <192581.c1274003317@nixpkgs.nixlore.dev>
In-Reply-To: <192581@nixpkgs.nixlore.dev>
References: <192581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192581#issuecomment-1274003317
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROOT 6.24.04 on Nixpkgs 21.11 and ROOT 6.24.06 on Nixpkgs 22.05 works fine. Nix usually just download it from the binary cache. It is ROOT 6.26 that fails to build.

Not sure if it has something to do with the patched (native) `_llvm_9`. If so, a workaround would be using the built-in LLVM (`-Dbuiltin_llvm=ON`) before figuring out how to make the native one works again.
