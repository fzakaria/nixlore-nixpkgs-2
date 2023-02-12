From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310: 3.10.9 -> 3.10.10; python311: 3.11.1 -> 3.11.2
Date: Sun, 12 Feb 2023 14:37:36 +0000
Message-ID: <215401.c1427049425@nixpkgs.nixlore.dev>
In-Reply-To: <215401@nixpkgs.nixlore.dev>
References: <215401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215401#issuecomment-1427049425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin failing in `darwin.apple_sdk_11_0.IOKit`

```
IOKit-x86_64-darwin> source root is .
IOKit-x86_64-darwin> setting SOURCE_DATE_EPOCH to timestamp 1633495632 of file ./IOUSBFamily-IOUSBFamily-630.4.5/USBProberV2/version.plist
IOKit-x86_64-darwin> patching sources
IOKit-x86_64-darwin> configuring
IOKit-x86_64-darwin> no configure script, doing nothing
IOKit-x86_64-darwin> building
IOKit-x86_64-darwin> no Makefile or custom buildPhase, doing nothing
IOKit-x86_64-darwin> installing
IOKit-x86_64-darwin> /nix/store/0lk5sy3ik47jz6wxyf1lbbmgkhk621g6-IOKit-/Library/Frameworks/IOKit.framework/Headers /private/tmp/nix-build-IOKit-.drv-0
IOKit-x86_64-darwin> /private/tmp/nix-build-IOKit-.drv-0
IOKit-x86_64-darwin> cp: cannot stat 'IOUSBFamily-630.4.5/IOUSBFamily/Headers/IOUSBLib.h': No such file or directory
```
