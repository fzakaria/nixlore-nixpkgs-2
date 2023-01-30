From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice Version: 7.3.7.2 not building on unstable
Date: Mon, 30 Jan 2023 03:47:28 +0000
Message-ID: <213502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213502
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *X*

### Build log
```
checking for exit in -lboost_date_time... yes
checking whether the Boost::Filesystem library is available... yes
checking for exit in -lboost_filesystem... yes
checking whether the Boost::IOStreams library is available... yes
checking for exit in -lboost_iostreams... yes
checking whether the Boost::Locale library is available... yes
checking for exit in -lboost_locale... yes
checking for boost/shared_ptr.hpp... yes
checking for boost/spirit/include/classic_core.hpp... yes
checking which mdds to use... external
checking for mdds-2.0 >= 2.0.0... no
configure: error: Package requirements (mdds-2.0 >= 2.0.0) were not met:

No package 'mdds-2.0' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables MDDS_CFLAGS
and MDDS_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
error: builder for '/nix/store/ag2ibpx124yh0lj6dgffd4yap2fmfkmj-libreoffice-7.3.7.2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/damv46qg69z04d829b1jg2cfag8w0xi3-libreoffice-7.3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yskzn9vcmyhvskxc6pcxim28fkh8frkk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga77m4zjn5dz385r3066cz3jj26aa8n8-nixos-system-bx26-23.05pre447289.9b97ad7b433.drv' failed to build
...


### Notify maintainers
<!--
https://github.com/domenkozar  https://github.com/7c6f434c  https://github.com/vcunat
-->

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213502
