From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Thu, 18 May 2023 14:01:33 +0000
Message-ID: <232621.c1553105840@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1553105840
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `HELIX_DISABLE_AUTO_GRAMMAR_BUILD` means users need to install tree-sitter grammars themselves. Is that an intended change?

Though, at least helix makes this easy: `hx --grammar fetch && hx --grammar build` worked for me.
