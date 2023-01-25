From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Wed, 25 Jan 2023 13:32:03 +0000
Message-ID: <212602.c1403620554@nixpkgs.nixlore.dev>
In-Reply-To: <212602@nixpkgs.nixlore.dev>
References: <212602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602#issuecomment-1403620554
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please share the full trace.
```
python3.10-aiohttp> Sourcing python-remove-tests-dir-hook
python3.10-aiohttp> Sourcing python-catch-conflicts-hook.sh
python3.10-aiohttp> Sourcing python-remove-bin-bytecode-hook.sh
python3.10-aiohttp> Sourcing pip-build-hook
python3.10-aiohttp> Using pipBuildPhase
python3.10-aiohttp> Using pipShellHook
python3.10-aiohttp> Sourcing pip-install-hook
python3.10-aiohttp> Using pipInstallPhase
python3.10-aiohttp> Sourcing python-imports-check-hook.sh
python3.10-aiohttp> Using pythonImportsCheckPhase
python3.10-aiohttp> Sourcing python-namespaces-hook
python3.10-aiohttp> Sourcing python-catch-conflicts-hook.sh
python3.10-aiohttp> unpacking sources
python3.10-aiohttp> unpacking source archive /nix/store/i4j1w19y8nkdwjz0pa7491gzwyr3pydi-aiohttp-3.8.3.tar.gz
python3.10-aiohttp> source root is aiohttp-3.8.3
python3.10-aiohttp> setting SOURCE_DATE_EPOCH to timestamp 1663765788 of file aiohttp-3.8.3/setup.cfg
python3.10-aiohttp> patching sources
python3.10-aiohttp> updateAutotoolsGnuConfigScriptsPhase
python3.10-aiohttp> configuring
python3.10-aiohttp> no configure script, doing nothing
python3.10-aiohttp> building
python3.10-aiohttp> Executing pipBuildPhase
python3.10-aiohttp> Creating a wheel...
python3.10-aiohttp> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
python3.10-aiohttp> Processing /build/aiohttp-3.8.3
python3.10-aiohttp>   Running command Preparing metadata (pyproject.toml)
python3.10-aiohttp>   Preparing metadata (pyproject.toml) ... done
python3.10-aiohttp> ERROR: Exception:
python3.10-aiohttp> Traceback (most recent call last):
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/cli/base_command.py", line 160, in exc_logging_wrapper
python3.10-aiohttp>     status = run_func(*args)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/cli/req_command.py", line 247, in wrapper
python3.10-aiohttp>     return func(self, options, args)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/commands/wheel.py", line 170, in run
python3.10-aiohttp>     requirement_set = resolver.resolve(reqs, check_supported_wheels=True)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/resolver.py", line 73, in resolve
python3.10-aiohttp>     collected = self.factory.collect_root_requirements(root_reqs)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 491, in collect_root_requirements
python3.10-aiohttp>     req = self._make_requirement_from_install_req(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 453, in _make_requirement_from_install_req
python3.10-aiohttp>     cand = self._make_candidate_from_link(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 206, in _make_candidate_from_link
python3.10-aiohttp>     self._link_candidate_cache[link] = LinkCandidate(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 297, in __init__
python3.10-aiohttp>     super().__init__(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 162, in __init__
python3.10-aiohttp>     self.dist = self._prepare()
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 231, in _prepare
python3.10-aiohttp>     dist = self._prepare_distribution()
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 308, in _prepare_distribution
python3.10-aiohttp>     return preparer.prepare_linked_requirement(self._ireq, parallel_builds=True)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 491, in prepare_linked_requirement
python3.10-aiohttp>     return self._prepare_linked_requirement(req, parallel_builds)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 577, in _prepare_linked_requirement
python3.10-aiohttp>     dist = _get_prepared_distribution(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 69, in _get_prepared_distribution
python3.10-aiohttp>     abstract_dist.prepare_distribution_metadata(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/distributions/sdist.py", line 61, in prepare_distribution_metadata
python3.10-aiohttp>     self.req.prepare_metadata()
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/req/req_install.py", line 535, in prepare_metadata
python3.10-aiohttp>     self.metadata_directory = generate_metadata(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/operations/build/metadata.py", line 35, in generate_metadata
python3.10-aiohttp>     distinfo_dir = backend.prepare_metadata_for_build_wheel(metadata_dir)
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/utils/misc.py", line 706, in prepare_metadata_for_build_wheel
python3.10-aiohttp>     return super().prepare_metadata_for_build_wheel(
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_vendor/pep517/wrappers.py", line 189, in prepare_metadata_for_build_wheel
python3.10-aiohttp>     return self._call_hook('prepare_metadata_for_build_wheel', {
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_vendor/pep517/wrappers.py", line 319, in _call_hook
python3.10-aiohttp>     raise BackendUnavailable(data.get('traceback', ''))
python3.10-aiohttp> pip._vendor.pep517.wrappers.BackendUnavailable: Traceback (most recent call last):
python3.10-aiohttp>   File "/nix/store/f2qkcpfq4bm1pdjld4yrbrbwnqsihpdl-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 77, in _build_backend
python3.10-aiohttp>     obj = import_module(mod_path)
python3.10-aiohttp>   File "/nix/store/mhw4rs4xb20acvn55iw5i5k5rhaqidnq-python3-3.10.9/lib/python3.10/importlib/__init__.py", line 126, in import_module
python3.10-aiohttp>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
python3.10-aiohttp> ModuleNotFoundError: No module named 'setuptools'
python3.10-aiohttp> note: keeping build directory '/nix/tmp/nix-build-python3.10-aiohttp-3.8.3.drv-7'
error: build of '/nix/store/8smpkz73w7aa50gkkrpdcxk51ic33whd-python3.10-aiohttp-3.8.3.drv' on 'ssh://nix@stallman' failed: error: builder for '/nix/store/8smpkz73w7aa50gkkrpdcxk51ic33whd-python3.10-aiohttp-3.8.3.drv' failed with exit code 2;
              last 10 log lines:
              >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
              >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
              >   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
              >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
              >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
              >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
              >   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
              > ModuleNotFoundError: No module named 'setuptools'
              >
              >
              For full logs, run 'nix log /nix/store/8smpkz73w7aa50gkkrpdcxk51ic33whd-python3.10-aiohttp-3.8.3.drv'.
error: builder for '/nix/store/8smpkz73w7aa50gkkrpdcxk51ic33whd-python3.10-aiohttp-3.8.3.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       >
       > note: keeping build directory '/nix/tmp/nix-build-python3.10-aiohttp-3.8.3.drv-7'
       For full logs, run 'nix log /nix/store/8smpkz73w7aa50gkkrpdcxk51ic33whd-python3.10-aiohttp-3.8.3.drv'.
```
