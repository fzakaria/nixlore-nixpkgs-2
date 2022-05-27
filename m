From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Fri, 27 May 2022 21:58:42 +0000
Message-ID: <174950.r988160562@nixpkgs.nixlore.dev>
In-Reply-To: <174950@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#pullrequestreview-988160562
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is the right approach due to scalability. If you look at neovim, there is a neovim-unwrapped package. There is a helper function `wrapNeovimUnstable ` which can be used to customize the wrapper, e.g. by setting `wrapperArgs`. (I personally use this to extend `LUA_PATH`.)
