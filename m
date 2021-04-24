From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-20.09] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Sat, 24 Apr 2021 17:48:20 +0000
Message-ID: <120554.c826128740@nixpkgs.nixlore.dev>
In-Reply-To: <120554@nixpkgs.nixlore.dev>
References: <120554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120554#issuecomment-826128740
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
HEAD is now at e938f1752cf steamPackages.steam: add udev rules
❯ nix-build -A steam
/nix/store/l66z4a30ilhyrna84y76bi5njms0hg9a-steam
❯ ./result/bin/steam
Running Steam on nixos 21.05.git.a9e6c0982fb 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Can't find 'steam-runtime-check-requirements', continuing anyway
WARNING: Using default/fallback debugger launch
/home/hexa/.local/share/Steam/ubuntu12_32/steam
[2021-04-24 19:48:01] Startup - updater built Apr 12 2021 18:51:36
Installing breakpad exception handler for appid(steam)/version(1618256785)
libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /lib32/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: swrast
SteamUpdateUI: An X Error occurred
X Error of failed request:  BadValue (integer parameter out of range for operation)
Major opcode of failed request:  149 (GLX)
Minor opcode of failed request:  3 (X_GLXCreateContext)
Value in failed request:  0x0
Serial number of failed request:  39
xerror_handler: X failed, continuing
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2021-04-24 19:48:01] Loading cached metrics from disk (/home/hexa/.local/share/Steam/package/steam_client_metrics.bin)
[2021-04-24 19:48:01] Using the following download hosts for Public, Realm steamglobal
[2021-04-24 19:48:01] 1. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2021-04-24 19:48:01] 2. https://cdn.akamai.steamstatic.com, /client/, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2021-04-24 19:48:01] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1618256785)
[2021-04-24 19:48:01] Checking for update on startup
[2021-04-24 19:48:01] Checking for available updates...
[2021-04-24 19:48:01] Downloading manifest: https://cdn.cloudflare.steamstatic.com/client/steam_client_ubuntu12
Installing breakpad exception handler for appid(steam)/version(1618256785)
[2021-04-24 19:48:01] Download skipped: /client/steam_client_ubuntu12 version 1618256785, installed version 1618256785, existing pending version 0
[2021-04-24 19:48:01] Nothing to do
[2021-04-24 19:48:01] Verifying installation...
[2021-04-24 19:48:01] Performing checksum verification of executable files
[2021-04-24 19:48:02] Verification complete
Loaded SDL version 2.0.15-6484190
libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /lib32/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: swrast
Steam: An X Error occurred
X Error of failed request:  BadMatch (invalid parameter attributes)
Major opcode of failed request:  149
Serial number of failed request:  40
xerror_handler: X failed, continuing
assert_20210424194801_1.dmp[100]: Uploading dump (out-of-process)
/tmp/dumps/assert_20210424194801_1.dmp
/home/hexa/.local/share/Steam/steam.sh: line 771:    94 Segmentation fault      (core dumped) $STEAM_DEBUGGER "$STEAMROOT/$STEAMEXEPATH" "$@"
```
