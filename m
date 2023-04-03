From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: init at 3.75.2
Date: Mon, 03 Apr 2023 22:30:31 +0000
Message-ID: <224166.c1495070129@nixpkgs.nixlore.dev>
In-Reply-To: <224166@nixpkgs.nixlore.dev>
References: <224166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224166#issuecomment-1495070129
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also included in https://github.com/NixOS/nixpkgs/pull/222012 which has been lingering for a while, but this is a newer version.
Note: I needed to put setuptools in propagatedBuildInputs to be able to actually run it, not sure why this PR can do without it.
```
$ ./result/bin/latex2mathml --help
Traceback (most recent call last):
  File "/nix/store/9m10f0i1ivg11cvip0gb806zr3dljp91-python3.10-latex2mathml-3.75.2/bin/.latex2mathml-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/9m10f0i1ivg11cvip0gb806zr3dljp91-python3.10-latex2mathml-3.75.2/lib/python3.10/site-packages/latex2mathml/converter.py", line 550, in main
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
