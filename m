From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-dns: 1.1.10 -> 2.0.0
Date: Tue, 27 Jul 2021 14:28:08 +0000
Message-ID: <131680.c887560711@nixpkgs.nixlore.dev>
In-Reply-To: <131680@nixpkgs.nixlore.dev>
References: <131680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131680#issuecomment-887560711
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions
Ignoring indexes: https://pypi.org/simple
Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-ephem-wheel-cache-st0zdco4
Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u
Initialized build tracking at /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u
Created build tracker: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u
Entered build tracker: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u
Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-wheel-5uwdjts3
Processing /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source
  Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-build-pvbjfob3
  Added file:///tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source to build tracker '/tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u'
    Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-modern-metadata-brve0037
    Running command /nix/store/p65xvir2nnvc2h1m52x82pkd9k7h9pzz-python3-3.8.10/bin/python3.8 /nix/store/rd3hpfj14zzl4yayfnzqdw5cjc817j7k-python3.8-pip-21.0.1/lib/python3.8/site-pack
    Preparing wheel metadata ... done
  Source in /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-build-pvbjfob3 has version 2.0.0, which satisfies requirement async-dns==2.0.0 from file:///tmp/nix-build-python3.
  Removed async-dns==2.0.0 from file:///tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source from build tracker '/tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi
Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-unpack-cl_gayg4
Building wheels for collected packages: async-dns
  Created temporary directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-wheel-e69fxuyx
  Destination directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-wheel-e69fxuyx
  Running command /nix/store/p65xvir2nnvc2h1m52x82pkd9k7h9pzz-python3-3.8.10/bin/python3.8 /nix/store/rd3hpfj14zzl4yayfnzqdw5cjc817j7k-python3.8-pip-21.0.1/lib/python3.8/site-packag
  Building wheel for async-dns (PEP 517) ... done
  Created wheel for async-dns: filename=async_dns-2.0.0-py3-none-any.whl size=34289 sha256=a257e47cc64022f95d570a1cd7f5fe90c2d8546b24fbe1049c3980a9a5832b96
  Stored in directory: /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-ephem-wheel-cache-st0zdco4/wheels/cd/34/c8/222e46c4a93c376f172cf493dc62e07467ab4197160bcca6fd
Successfully built async-dns
Removed build tracker: '/tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/pip-req-tracker-ctemi10u'
Finished creating a wheel...
Finished executing pipBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source/dist /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source
Processing ./async_dns-2.0.0-py3-none-any.whl
Installing collected packages: async-dns
Successfully installed async-dns-2.0.0
/tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1s3ziccc9mnqpbdp77qqlixydw8rw7xv-python3.8-async-dns-2.0.0
strip is /nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1s3ziccc9mnqpbdp77qqlixydw8rw7xv-python3.8-async-dns-2.0.0/lib 
patching script interpreter paths in /nix/store/1s3ziccc9mnqpbdp77qqlixydw8rw7xv-python3.8-async-dns-2.0.0
checking for references to /tmp/nix-build-python3.8-async-dns-2.0.0.drv-0/ in /nix/store/1s3ziccc9mnqpbdp77qqlixydw8rw7xv-python3.8-async-dns-2.0.0...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
rm: cannot remove 'tests/test_resolver.py': No such file or directory
```
