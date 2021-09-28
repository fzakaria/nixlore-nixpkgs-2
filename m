From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdc++ error while installing vscode-extensions.ms-python.python
Date: Tue, 28 Sep 2021 23:17:50 +0000
Message-ID: <139813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139813
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While trying to install this extension an error occurs. 

### Steps To Reproduce
`nix-shell -p vscode-extensions.ms-python.python`

### Expected behavior
Successful install

### Screenshots
N/A

### Additional context
Logs:
```
$ nix-shell -p vscode-extensions.ms-python.python
these derivations will be built:
  /nix/store/r6lq1zsf3y006113k3nh20yywazbq4zl-vscode-extension-ms-python-python-2021.5.829140558.drv
building '/nix/store/r6lq1zsf3y006113k3nh20yywazbq4zl-vscode-extension-ms-python-python-2021.5.829140558.drv'...
unpacking sources
unpacking source archive /nix/store/lxcn27jsgx7c5pcqw4m5lyz39caqj6hx-ms-python-python.zip
source root is extension
setting SOURCE_DATE_EPOCH to timestamp 1620673574 of file extension/README.md
patching sources
configuring
building
installing
post-installation fixup
patching script interpreter paths in /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558
checking for references to /build/ in /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_cython.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_cython.cpython-38-i386-linux-gnu.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/_pydevd_frame_eval/pydevd_frame_evaluator.cpython-38-i386-linux-gnu.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/_pydevd_frame_eval/pydevd_frame_evaluator.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/pydevd_attach_to_process/attach_linux_amd64.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/pydevd_attach_to_process/attach_linux_x86.so
  libstdc++.so.6 -> not found!
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libdbgshim.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/Microsoft.Python.LanguageServer
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/createdump
  libmscordaccore.so -> found: /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30:/nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.Security.Cryptography.Native.OpenSsl.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libhostfxr.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.Native.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.Net.Http.Native.so
  libcurl.so.4 -> found: /nix/store/fzhgkh90jm1lgvm63rhbmvnbs3dl2657-curl-7.76.1/lib/libcurl.so.4
setting RPATH to: /nix/store/fzhgkh90jm1lgvm63rhbmvnbs3dl2657-curl-7.76.1/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libcoreclrtraceptprovider.so
  liblttng-ust.so.0 -> not found!
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.Net.Security.Native.so
  libgssapi_krb5.so.2 -> found: /nix/store/ga6avwlcsw00lfwwgpfrjw6s8rsshl7h-libkrb5-1.18/lib/libgssapi_krb5.so.2
setting RPATH to: /nix/store/ga6avwlcsw00lfwwgpfrjw6s8rsshl7h-libkrb5-1.18/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.IO.Compression.Native.so
  libz.so.1 -> found: /nix/store/43zy3j9a11icz158b336ahzf3bg7ykm1-zlib-1.2.11/lib/libz.so.1
setting RPATH to: /nix/store/43zy3j9a11icz158b336ahzf3bg7ykm1-zlib-1.2.11/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libmscordbi.so
  libmscordaccore.so -> found: /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30:/nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libclrjit.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libcoreclr.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/System.Globalization.Native.so
searching for dependencies of /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libhostpolicy.so
  libstdc++.so.6 -> found: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib
autoPatchelfHook could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libcoreclrtraceptprovider.so
autoPatchelfHook could not satisfy dependency libstdc++.so.6 wanted by /nix/store/9f4z1942ssqcdbwmj8m0d5p8dkz8fpfn-vscode-extension-ms-python-python-2021.5.829140558/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/_vendored/pydevd/pydevd_attach_to_process/attach_linux_x86.so
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/r6lq1zsf3y006113k3nh20yywazbq4zl-vscode-extension-ms-python-python-2021.5.829140558.drv' failed with exit code 1
error: build of '/nix/store/r6lq1zsf3y006113k3nh20yywazbq4zl-vscode-extension-ms-python-python-2021.5.829140558.drv' failed
```

### Notify maintainers
@jraygauthier

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/qbflrvs01i9ygdf4dsmcxcacc22x1kg9-nix-info
copying path '/nix/store/qbflrvs01i9ygdf4dsmcxcacc22x1kg9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-7614-generic, Pop!_OS, 20.04 LTS`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(scoder12): `"home-manager, nixpkgs-21.11pre318361.a3a23d9599b"`
 - nixpkgs: `/home/scoder12/.nix-defexpr/channels/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- vscode-extensions.ms-python.python
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139813
