From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Thu, 12 Oct 2023 20:40:41 +0000
Message-ID: <257063.c1760336051@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1760336051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Dependencies for [mason.nvim](https://github.com/williamboman/mason.nvim/blob/cd7835b15f5a4204fc37e0aa739347472121a54c/README.md#requirements): cargo, curl, gnutar, gzip, nodejs (so that npm is in the binary path), unzip.
> 
> Adding build tools like cargo and node (which mason.nvim lists them as **optional** dependencies) would be overkill. The list of build tools mason.nvim could potentially try to shell out to is extremely long: See [`mason.nvim/health.lua`](https://github.com/williamboman/mason.nvim/blob/cd7835b15f5a4204fc37e0aa739347472121a54c/lua/mason/health.lua).
> 
> `vimPlugins.mason-nvim` doesn't come with any optional runtime dependencies.

Ah, good point. The others still apply.
