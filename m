From: "weewoo22" <weewoo22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sun, 12 Dec 2021 17:10:10 +0000
Message-ID: <147596.c991935001@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-991935001
X-GitHub-Login: weewoo22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now I'm getting a few errors spammed in `dmesg`:
- `Could not find 'android.hardware.graphics.composer@2.1::IComposer/default' for ctl.interface_start`
- `libprocessgroup: Failed to make and chown /acct/uid_0: Read-only file system`
- `init: createProcessGroup(0, 730) failed for service 'vendor.hwcomposer-2-1': Read-only file system`
- `init: Unable to set property 'ro.init.updatable_crashing_process_name' to 'vendor.hwcomposer-2-1' from uid:0 gid:0 pid:1: Read-only property was already set`
- `init: Unable to set property 'ro.init.updatable_crashing' to '1' from uid:0 gid:0 pid:1: Read-only property was already set`
- `init: createProcessGroup(1000, 1894) failed for service 'surfaceflinger': Read-only file system`
- `init: Failed to bind socket 'pdx/system/vr/display/client': No such file or directory`
- `init: Failed to bind socket 'pdx/system/vr/display/manager': No such file or directory`
- `init: Failed to bind socket 'pdx/system/vr/display/vsync': No such file or directory`

And `waydroid show-full-ui` spams `Failed to get service waydroidplatform, trying again...`
