From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: init at 1.1
Date: Thu, 30 Jul 2020 03:57:56 +0000
Message-ID: <94203.rc462719991@nixpkgs.nixlore.dev>
In-Reply-To: <94203.rc462715677@nixpkgs.nixlore.dev>
References: <94203@nixpkgs.nixlore.dev> <94203.rc462715677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94203#discussion_r462719991
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autotiling/default.nix b/pkgs/misc/autotiling/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hwvy9bxwv9fakqqiyrkmpckxgm0z85c240p84ibdhja9sm086v0";
> +  };
> +
> +  propagatedBuildInputs = [ i3ipc importlib-metadata ];
> +  doCheck = false;

```
wrapping '/nix/store/pmsr2q6r0cw67rhvnhh61azw61aky8fg-autotiling-1.1/bin/autotiling'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom buildPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing autotiling.egg-info/PKG-INFO
writing dependency_links to autotiling.egg-info/dependency_links.txt
writing entry points to autotiling.egg-info/entry_points.txt
writing requirements to autotiling.egg-info/requires.txt
writing top-level names to autotiling.egg-info/top_level.txt
reading manifest file 'autotiling.egg-info/SOURCES.txt'
writing manifest file 'autotiling.egg-info/SOURCES.txt'
running build_ext
usage: nix_run_setup
       [-h]
       [--debug]
nix_run_setup: error: unrecognized arguments: test
builder for '/nix/store/g4l6jjhc55lpk176zbkk8y5q1ks87y7j-autotiling-1.1.drv' failed with exit code 2
```
