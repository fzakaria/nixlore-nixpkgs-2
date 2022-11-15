From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Tue, 15 Nov 2022 21:58:03 +0000
Message-ID: <201095.c1315912926@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-1315912926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin:

```
patching sources
'BaseTools' -> '/nix/store/q0g0yi53xcq55l1hnfjjl0hcb279j819-edk2-202205/BaseTools'
configuring
Using EDK2 in-source Basetools
WORKSPACE: /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source
EDK_TOOLS_PATH: /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source/BaseTools
CONF_PATH: /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source/Conf
Copying $EDK_TOOLS_PATH/Conf/build_rule.template
     to /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source/Conf/build_rule.txt
Copying $EDK_TOOLS_PATH/Conf/tools_def.template
     to /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source/Conf/tools_def.txt
Copying $EDK_TOOLS_PATH/Conf/target.template
     to /private/tmp/nix-build-edk2-uefi-shell-202205.drv-0/source/Conf/target.txt
building
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
error: builder for '/nix/store/1b9bvfihmbrwn38vl218gx6svf2j8v4y-edk2-uefi-shell-202205.drv' failed with exit code 1;
```
