From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 20:57:55 +0000
Message-ID: <198606.c1296349414@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1296349414
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried wrapping everything in  `current.futures.ThreadPoolExecutor.map` and then concating the strings in the end, but I didn't see any performance gain, probably because the internal `nix` calls made by `nix-prefetch` are still single threaded due to locking
