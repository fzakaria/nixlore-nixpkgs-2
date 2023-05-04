From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Thu, 04 May 2023 01:39:35 +0000
Message-ID: <229718.c1533956997@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1533956997
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius re-targeted to master, and also got the new version up to 3.1.36. It's still on LLVM 15 with the patch for now, since LLVM 16 isn't quite building for me on my local aarch64 mac. It's quite possible once hydra gets through another round on the master branch that I can pull a built LLVM 16 from cache and get that resolved.
