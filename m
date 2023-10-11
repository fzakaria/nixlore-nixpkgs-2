From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.typescript-tools-nvim: init at unstable-2023-10-04
Date: Wed, 11 Oct 2023 12:46:12 +0000
Message-ID: <260408.c1757609127@nixpkgs.nixlore.dev>
In-Reply-To: <260408@nixpkgs.nixlore.dev>
References: <260408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260408#issuecomment-1757609127
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you add plenary as a dependency in pkgs/applications/editors/vim/plugins/overrides.nix (follow the examples), maybe lspconfig too.  Also would be nice if you could run a nixpkgs-review on the result as these updates tend to break rust-based plugins
