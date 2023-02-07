From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Tue, 07 Feb 2023 00:29:45 +0000
Message-ID: <213983.c1419988162@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1419988162
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak It's my first attempt at running Steam. I'm trying it on a newly installed but [old computer](https://www.tsbohemia.cz/lenovo-thinkpad-edge-e530c-nzy53mc-_d183075.html) (GPU - Mesa Intel® HD Graphics 2500 (IVB GT1), [GNOME](https://gitlab.com/nesnera/nix_configs/-/blob/19a336c273487a80bb5791c23aed97ce3ad572cf/profiles/gnome.nix), [machine](https://gitlab.com/nesnera/nix_configs/-/blob/19a336c273487a80bb5791c23aed97ce3ad572cf/machines/E530c.nix)) by [this configuration](https://gitlab.com/nesnera/nix_configs/-/blob/19a336c273487a80bb5791c23aed97ce3ad572cf/profiles/games.nix).

CLI output update
```
$ steam
bin_steam.sh[13006]: Setting up Steam content in /home/helena/.local/share/Steam
steam.sh[13006]: Running Steam on nixos 22.11 64-bit
steam.sh[13006]: STEAM_RUNTIME is enabled automatically
setup.sh[13108]: Updating Steam runtime environment...
setup.sh[13108]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
run.sh[13161]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[13006]: Can't find 'steam-runtime-check-requirements', continuing anyway
Installing breakpad exception handler for appid(steam)/version(0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
steam.sh[13006]: Restarting Steam by request...
steam.sh[13006]: Running Steam on nixos 22.11 64-bit
steam.sh[13006]: STEAM_RUNTIME has been set by the user to: /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime
setup.sh[13417]: Forced use of runtime version for 32-bit libdbusmenu-gtk.so.4
setup.sh[13417]: Forced use of runtime version for 32-bit libgtk-x11-2.0.so.0
setup.sh[13417]: Forced use of runtime version for 32-bit libcurl-gnutls.so.4
setup.sh[13417]: Forced use of runtime version for 32-bit libdbusmenu-glib.so.4
setup.sh[13417]: Forced use of runtime version for 32-bit libcurl.so.4
setup.sh[13417]: Forced use of runtime version for 64-bit libcurl-gnutls.so.4
setup.sh[13417]: Forced use of runtime version for 64-bit libcurl.so.4
setup.sh[13417]: Forced use of runtime version for 32-bit libdbus-1.so.3
run.sh[13982]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[13006]: Steam client's requirements are satisfied
Loaded SDL version 3.0.0-765-gc4db0725e
GetWin32Stats: display was not open yet, good
steamwebhelper.sh[14008]: Runtime for steamwebhelper: defaulting to /home/helena/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[14008]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
assert_20230207003718_6.dmp[14025]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230207003718_6.dmp
crash_20230207003718_7.dmp[14030]: Uploading dump (out-of-process)
/tmp/dumps/crash_20230207003718_7.dmp
assert_20230207003718_6.dmp[14025]: Finished uploading minidump (out-of-process): success = yes
assert_20230207003718_6.dmp[14025]: response: CrashID=bp-35b17cba-d64e-4a47-a8f8-c2c472230206
assert_20230207003718_6.dmp[14025]: file ''/tmp/dumps/assert_20230207003718_6.dmp'', upload yes: ''CrashID=bp-35b17cba-d64e-4a47-a8f8-c2c472230206''
crash_20230207003718_7.dmp[14030]: Finished uploading minidump (out-of-process): success = yes
crash_20230207003718_7.dmp[14030]: response: CrashID=bp-f94ccbb6-4bce-4753-bdf4-17fe12230206
crash_20230207003718_7.dmp[14030]: file ''/tmp/dumps/crash_20230207003718_7.dmp'', upload yes: ''CrashID=bp-f94ccbb6-4bce-4753-bdf4-17fe12230206''
/home/helena/.local/share/Steam/steam.sh: řádek 798: 14005 Segmentation fault      (core dumped [obraz paměti uložen]) "$STEAMROOT/$STEAMEXEPATH" "$@"
```
### Metadata update
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2028.def9e420d27`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
