From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 0.2.2 -> 0.2.3
Date: Fri, 04 Dec 2020 14:45:06 +0000
Message-ID: <105862.c738822760@nixpkgs.nixlore.dev>
In-Reply-To: <105862@nixpkgs.nixlore.dev>
References: <105862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105862#issuecomment-738822760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105862` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.duckdb
- python38Packages.duckdb
- python39Packages.duckdb

  1 package built:

- duckdb
```
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 85, in <module>
    (source_list, include_list, original_sources) = package_build.build_package(os.path.join(script_path, 'duckdb'))
  File "/private/tmp/nix-build-python3.7-duckdb-0.2.3.drv-0/source/tools/pythonpkg/../../scripts/package_build.py", line 133, in build_package
    githash = git_commit_hash()
  File "/private/tmp/nix-build-python3.7-duckdb-0.2.3.drv-0/source/tools/pythonpkg/../../scripts/package_build.py", line 70, in git_commit_hash
    return subprocess.check_output(['false','log','-1','--format=%h']).strip().decode('utf8')
  File "/nix/store/1zgzhh71ivf4bc322l6vhlb6m9wlaq8k-python3-3.7.9/lib/python3.7/subprocess.py", line 411, in check_output
    **kwargs).stdout
  File "/nix/store/1zgzhh71ivf4bc322l6vhlb6m9wlaq8k-python3-3.7.9/lib/python3.7/subprocess.py", line 512, in run
    output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['false', 'log', '-1', '--format=%h']' returned non-zero exit status 1.
```
