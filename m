From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.2.1 -> 3.7.0
Date: Tue, 29 Mar 2022 00:46:35 +0000
Message-ID: <141718.c1081287674@nixpkgs.nixlore.dev>
In-Reply-To: <141718@nixpkgs.nixlore.dev>
References: <141718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141718#issuecomment-1081287674
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to hack on neovim which required a newer libuv, so I spent a few hours on this issue and related (https://github.com/NixOS/nixpkgs/issues/163134) and found the luarocks bug https://github.com/luarocks/luarocks/issues/1402 (marked as wont fix). I ended up doing things sideways: Could anyone check that https://github.com/NixOS/nixpkgs/pull/166162 works for them ?
