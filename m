From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks update
Date: Sun, 04 Sep 2022 21:51:05 +0000
Message-ID: <189659.c1236421414@nixpkgs.nixlore.dev>
In-Reply-To: <189659@nixpkgs.nixlore.dev>
References: <189659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189659#issuecomment-1236421414
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so nixpkgs-review gives me 
````
error: hash mismatch in fixed-output derivation '/nix/store/v70rq2i2crkwjsvkwywdc81r9cjvnf1i-source.drv':
         specified: sha256-mY5V3P08CTdRJGIe8QvRFxusQPhpUk89dV3rSQX6/c0=
            got:    sha256-u3Q4xPJ9HFWvUxcru7ACE6tuySVyPwii+Gm9pmrsG4s=
error: 1 dependencies of derivation '/nix/store/1vqpfrrhsb1qyzfy2h6vv8kfsxmj53v4-vimplugin-editorconfig-vim-2022-06-20.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/6rzyf3r2947rg9h1zgjxh50dr5m1i86f-source.drv':
         specified: sha256-w99uiDH/ee5o6cYtCz14QcvjNC33Q36xlDL4+bxY+eg=
            got:    sha256-KvgUJtP0h5UlhwNm09t+uSszTNTt6to/UMQsQLV6V5A=
error: 1 dependencies of derivation '/nix/store/fqdaz8wbxfqcl8frf6rrm4mrdbn3cr7n-vimplugin-flake8-vim-2020-10-20.drv' failed to build
warning: dumping very large path (> 256 MiB); this may run out of memory
error: hash mismatch in fixed-output derivation '/nix/store/3im3df2vwkwj2lcikq4rq44p4yk1qah9-source.drv':
         specified: sha256-uHrIRiq2jGtXOamBvLlU+HVhs9JCUGy3h1HPpu2KBIg=
            got:    sha256-LqVNu9umzY2Xjzwj7F/x3ikS6t4+kclY2sr2uJ9XsPg=
error: 1 dependencies of derivation '/nix/store/6059ws1hadymfwv4wzfy5j9zkr22pfgh-vimplugin-tabnine-vim-2022-02-25.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/s8fng3p3q0aywvl7brsrr0w5ajwk4fyr-source.drv':
         specified: sha256-fKtNvW/j1y0FaN8DRfZpciFN/CCnb0cr6LdVj8tTJD8=
            got:    sha256-SVSLRza2J8YTRTse5klmhpCYnww1dUE0Jln5SLW+aEo=
error: 1 dependencies of derivation '/nix/store/gy5h62xq5ghqpz6jfmyhgrrq7dpra7yl-vimplugin-python-mode-2022-01-28.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/34qjnyzj56917xb1xfikx34sb2hgq8kl-source.drv':
         specified: sha256-c/LCFtdiyoCNCIpoiDaUAl6BC5/Lh5D43+CRuGxNrD4=
            got:    sha256-4CoZecwyKJ4zhnzzxMJNF5nZZKfULrzNarX1PwJV74o=
```

I am not sure why :/
