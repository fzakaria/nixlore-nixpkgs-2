From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnix-lsp: use nix (2.4)
Date: Mon, 15 Nov 2021 07:58:48 +0000
Message-ID: <145237.c968623946@nixpkgs.nixlore.dev>
In-Reply-To: <145237@nixpkgs.nixlore.dev>
References: <145237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145237#issuecomment-968623946
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We use `nix __dump-builtins` to provide `builtins`-completions, but this is optional (i.e. a hard-coded list of builtins is used if Nix 2.3 is in use, but no arg names or documentation is available in the completion then). In the end `rnix-lsp` should (and does) use the system-wide Nix.
> 
> We only need this for the tests to work fine.

@Ma27 should I merge this?
