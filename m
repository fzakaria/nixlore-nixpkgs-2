From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Fri, 11 Aug 2023 19:53:25 +0000
Message-ID: <247474.c1675294128@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#issuecomment-1675294128
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's already upstreamed, it's only a problem on old LLVM versions (<15, but it's almost completely fixed on 14), see ex. https://github.com/llvm/llvm-project/commit/ac0d1d5c7b7e0d572e35e31e0b59be765ca42a48
