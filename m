From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sun, 16 Jan 2022 03:22:49 +0000
Message-ID: <150239.c1013802708@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-1013802708
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! It's working for me on NixOS after updating the elisp-tree-sitter [hash](https://github.com/mcwitt/nixpkgs/commit/8addacafd5eb5163ad546d0e3aad78146111dbf0). Also, should the [queries](https://github.com/emacs-tree-sitter/tree-sitter-langs/tree/master/queries) subdir be included in the package? (`tree-sitter-hl-mode` had no effect for me until I added [this](https://github.com/mcwitt/nixpkgs/commit/b50f18e6a13b5136aded7ed06a5e675d369f196f)).
