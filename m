From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Mon, 09 Mar 2026 21:21:57 +0000
Message-ID: <103997.c4026994230@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-4026994230
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to point out that whatsapp-chat-exporter is broken. Not sure if because of this
```
whatsapp-chat-exporter> Sourcing python-remove-tests-dir-hook
whatsapp-chat-exporter> Sourcing python-catch-conflicts-hook.sh
whatsapp-chat-exporter> Sourcing python-remove-bin-bytecode-hook.sh
whatsapp-chat-exporter> Sourcing pypa-build-hook
whatsapp-chat-exporter> Using pypaBuildPhase
whatsapp-chat-exporter> Sourcing python-runtime-deps-check-hook
whatsapp-chat-exporter> Using pythonRuntimeDepsCheckHook
whatsapp-chat-exporter> Sourcing pypa-install-hook
whatsapp-chat-exporter> Using pypaInstallPhase
whatsapp-chat-exporter> Sourcing python-imports-check-hook.sh
whatsapp-chat-exporter> Using pythonImportsCheckPhase
whatsapp-chat-exporter> Sourcing python-namespaces-hook
whatsapp-chat-exporter> Sourcing python-catch-conflicts-hook.sh
whatsapp-chat-exporter> Running phase: unpackPhase
whatsapp-chat-exporter> unpacking source archive /nix/store/nai50ai2924s9di247hszp9v20qwii9y-source
whatsapp-chat-exporter> source root is source
whatsapp-chat-exporter> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_vcards_contacts.py"
whatsapp-chat-exporter> Running phase: patchPhase
whatsapp-chat-exporter> Running phase: updateAutotoolsGnuConfigScriptsPhase
whatsapp-chat-exporter> Running phase: configurePhase
whatsapp-chat-exporter> no configure script, doing nothing
whatsapp-chat-exporter> Running phase: buildPhase
whatsapp-chat-exporter> Executing pypaBuildPhase
whatsapp-chat-exporter> Creating a wheel...
whatsapp-chat-exporter> pypa build flags: --no-isolation --outdir dist/ --wheel
whatsapp-chat-exporter> * Getting build dependencies for wheel...
whatsapp-chat-exporter>
whatsapp-chat-exporter> Traceback (most recent call last):
whatsapp-chat-exporter>   File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
whatsapp-chat-exporter>     raise BackendUnavailable(
whatsapp-chat-exporter>     ...<4 lines>...
whatsapp-chat-exporter>     )
whatsapp-chat-exporter> pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'
whatsapp-chat-exporter>
whatsapp-chat-exporter> ERROR Backend 'setuptools.build_meta' is not available.
```
