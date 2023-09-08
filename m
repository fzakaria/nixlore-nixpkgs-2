From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unity3d Playmode Crashing After a Few Seconds
Date: Fri, 08 Sep 2023 09:29:51 +0000
Message-ID: <253998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253998
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open any project in 2021.3.30f1 (I say 2021.3.30f1 cause its the only one I have tried it with)
2. Try and enter playermode
3. Unity crashes

### Expected behavior
Unity should enter play mode without crashing

### Error
```
CCrossProcessPipe::BWrite wrote too few bytes: 32 (Broken pipe).  Continuing.
src/common/pipes.cpp (883) : fatal stalled cross-thread pipe (pipe is disconnected).
src/common/pipes.cpp (883) : fatal stalled cross-thread pipe (pipe is disconnected).
src/common/pipes.cpp (883) : Fatal assert; application exiting
assert_20230908191911_3.dmp[14186]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230908191911_3.dmp
assert_20230908191911_3.dmp[14186]: Finished uploading minidump (out-of-process): success = no
assert_20230908191911_3.dmp[14186]: error: libcurl.so: cannot open shared object file: No such file or directory
assert_20230908191911_3.dmp[14186]: file ''/tmp/dumps/assert_20230908191911_3.dmp'', upload no: ''libcurl.so: cannot open shared object file: No such file or directory''
```
From unity's Editor.log

### Notify maintainers
@tesq0 
@huantianad 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.3242.da5adce0ffaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(ilikefrogs101): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253998
