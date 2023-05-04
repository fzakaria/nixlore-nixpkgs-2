From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Thu, 04 May 2023 13:07:52 +0000
Message-ID: <229718.c1534751925@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1534751925
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you really want this bump quickly, I would try to go and upgrade our `llvmPackages_git` to llvm17 and try to build `emscripten` against that. Not sure, it helps, but if this fails, we can merge your solution I think, I just want to avoid such type of patches on a LLVM version just for emscripten.
