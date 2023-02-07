From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add plenary-nvim as a lua dependency
Date: Tue, 07 Feb 2023 21:23:38 +0000
Message-ID: <215183.c1421470752@nixpkgs.nixlore.dev>
In-Reply-To: <215183@nixpkgs.nixlore.dev>
References: <215183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215183#issuecomment-1421470752
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just cloning `plenary` and `nvim-lspconfig` to the same directory `typescript.nvim` is in worked for me. I am in no way associated with upstream, and I'm not sure what changes could be made upstream to make this easier, feel free to do whatever you want.

btw, I have been assuming that you were trying to pass `make test` instead of packaging typescript.nvim in nix. If you are trying to package typescript.nvim, the easiest way to do it would be to disable the tests
