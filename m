From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?steam_not_launch=EF=BC=81?=
Date: Thu, 10 Sep 2020 14:55:19 +0000
Message-ID: <97665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97665
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running Steam on nixos 20.03.git.bdd5d2d0a6cM 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
[2020-09-10 22:45:17] Startup - updater built Apr  9 2019 22:48:20
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2020-09-10 22:45:17] Verifying installation...
[2020-09-10 22:45:17] Unable to read and verify install manifest /home/prehonor/.local/share/Steam/package/steam_client_ubuntu12.installed
[2020-09-10 22:45:17] Verification complete
[2020-09-10 22:45:17] Downloading Update...
[2020-09-10 22:45:17] Checking for available update...
[2020-09-10 22:45:17] Downloading manifest: client-download.steampowered.com/client/steam_client_ubuntu12
[2020-09-10 22:45:18] Download failed: http error 0 (client-download.steampowered.com/client/steam_client_ubuntu12)
[2020-09-10 22:45:18] Downloading manifest: media.steampowered.com/client/steam_client_ubuntu12
[2020-09-10 22:45:18] Download failed: http error 0 (media.steampowered.com/client/steam_client_ubuntu12)
[2020-09-10 22:45:18] failed to load manifest from buffer.
[2020-09-10 22:45:18] Failed to load manifest
[2020-09-10 22:45:18] Error: Download failed: http error 0
[2020-09-10 22:45:18] Error: Steam needs to be online to update.         Please confirm your network connection and try again.
[2020-09-10 22:46:09] Shutdown
threadtools.cpp (3225) : Assertion Failed: Illegal termination of worker thread 'Thread(0x0x577551c0/0x0xf7100b'
Installing breakpad exception handler for appid(steam)/version(1.0)
crash_20200910224610_7.dmp[5750]: Uploading dump (out-of-process)
/tmp/dumps/crash_20200910224610_7.dmp
threadtools.cpp (3225) : Assertion Failed: Illegal termination of worker thread 'Thread(0x0x577551c0/0x0xf7100b'
crash_20200910224610_7.dmp[5750]: Finished uploading minidump (out-of-process): success = yes
crash_20200910224610_7.dmp[5750]: response: CrashID=bp-efae0802-602d-421c-8bb7-5db922200910
crash_20200910224610_7.dmp[5750]: file ''/tmp/dumps/crash_20200910224610_7.dmp'', upload yes: ''CrashID=bp-efae0802-602d-421c-8bb7-5db922200910''

**To Reproduce**
Steps to reproduce the behavior:
1.  add steam package：
environment.systemPackages = with pkgs; [
  ...
  steam
  ];
2. run steam in terminal

**Expected behavior**
steam launch successfully

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.git.bdd5d2d0a6cM (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97665
