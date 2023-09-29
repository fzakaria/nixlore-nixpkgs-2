From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readmdict: init at 0.1.1
Date: Fri, 29 Sep 2023 18:50:29 +0000
Message-ID: <257437.c1741344074@nixpkgs.nixlore.dev>
In-Reply-To: <257437@nixpkgs.nixlore.dev>
References: <257437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257437#issuecomment-1741344074
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a `--pure` nix-shell i get this error:
```
$ readmdict
Traceback (most recent call last):
  File "/nix/store/545p7qvfy959mbs9962jg8c6bkrcs80j-python3.10-readmdict-0.1.1/bin/.readmdict-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/545p7qvfy959mbs9962jg8c6bkrcs80j-python3.10-readmdict-0.1.1/lib/python3.10/site-packages/readmdict/__main__.py", line 47, in main
    import tkinter
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/tkinter/__init__.py", line 37, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ModuleNotFoundError: No module named '_tkinter'
```
