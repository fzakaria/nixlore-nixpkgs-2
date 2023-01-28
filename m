From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: 1 dependencies of derivation '/nix/store/gyaqib3j5k54m2y9fp3afgrszr7qbwfy-vscode-extension-ms-python-python-2022.19.13351014.drv' failed to build
Date: Sat, 28 Jan 2023 07:14:30 +0000
Message-ID: <211807.c1407316069@nixpkgs.nixlore.dev>
In-Reply-To: <211807@nixpkgs.nixlore.dev>
References: <211807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211807#issuecomment-1407316069
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```fish
dotfiles on main +57 -291 [!+] via  impure (dotfiles) 
λ nix log /nix/store/d1f06n0mk8zcdh3zjbzqf1bnkh7rd810-python3.10-jedi-language-server-0.40.0.drv                                             
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh


Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ahg859mn19r57xj2pkwm5pqqizrl9gbc-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_data/symbol/symbol_test1.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache ha>
Processing /build/source
  Running command Preparing metadata (pyproject.toml)
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: jedi-language-server
  Running command Building wheel for jedi-language-server (pyproject.toml)
  Building wheel for jedi-language-server (pyproject.toml) ... done
  Created wheel for jedi-language-server: filename=jedi_language_server-0.40.0-py3-none-any.whl size=31749 sha256=d3b72010093bfb920a8f33429497c>
  Stored in directory: /build/pip-ephem-wheel-cache-vd45o2zw/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
Successfully built jedi-language-server
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/jedi_language_server-0.40.0...OK
Repacking wheel as ./jedi_language_server-0.40.0-py3-none-any.whl...OK
/build/source
Finished executing pipBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./jedi_language_server-0.40.0-py3-none-any.whl
Requirement already satisfied: jedi<0.19.0,>=0.18.1 in /nix/store/6q1fc534wap1akshz8g9fzvwv9353xgl-python3.10-jedi-0.18.2/lib/python3.10/site-p>
Requirement already satisfied: pydantic<2.0.0,>=1.9.1 in /nix/store/pjfahwd9qwy0xdn88jx8msc86mgi31i3-python3.10-pydantic-1.10.4/lib/python3.10/>
Requirement already satisfied: docstring-to-markdown<1.0.0 in /nix/store/fwyrwkvx09jk966pyjb2mssjvwjn6r6b-python3.10-docstring-to-markdown-0.11>
ERROR: Could not find a version that satisfies the requirement lsprotocol>=2022.0.0a9 (from jedi-language-server) (from versions: none)
ERROR: No matching distribution found for lsprotocol>=2022.0.0a9
```
