From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim tridactyl
Date: Fri, 04 Nov 2022 05:28:33 +0000
Message-ID: <199042.c1302995390@nixpkgs.nixlore.dev>
In-Reply-To: <199042@nixpkgs.nixlore.dev>
References: <199042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199042#issuecomment-1302995390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
error: hash mismatch in fixed-output derivation '/nix/store/smxd29fmkm8bh7xsqcly55421sdpakzg-source.drv':
         specified: sha256-l2GS+7WOzEOYbmTxOiykLhQpY5qYGpqjdkfRif7YSAk=
            got:    sha256-qPax/8RwpgUJ8DMcH0hHkXHzgBw1Hw1iSqsZnGZgQZk=
error: 1 dependencies of derivation '/nix/store/mwaq15lb71p40zl4ngyaqr2zv4ya5ray-vimplugin-editorconfig-vim-2022-10-30.drv' failed to build
```
even though you changed both `rev` and `sha256`. What could be the source of non-reproducability when using `fetchSubmodules = true`?
On what kind of machine did you compute these hashes?
