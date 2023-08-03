From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 13:06:04 +0000
Message-ID: <246577.c1663951660@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663951660
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👍, at this point I consider this ready to go (pending ofbor checks, and any further tests you want to do) unless someone can spot any further issues with it. I'm not currently trying to do any darwin tests.

I left a few Darwin-related comments. The stdenv changes should be dropped, but it otherwise looks good. I’ll defer to the LLVM maintainers, but I expect the working commits will need squashed.

Edit: Thanks for the quick update. LGTM for Darwin. I’ll defer to the LLVM maintainers on the rest.
