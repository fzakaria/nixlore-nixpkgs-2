From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: 465.31 -> 470.42.01
Date: Wed, 23 Jun 2021 11:05:13 +0000
Message-ID: <127812.c866743057@nixpkgs.nixlore.dev>
In-Reply-To: <127812@nixpkgs.nixlore.dev>
References: <127812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127812#issuecomment-866743057
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New nvidia settings version is also available now

@baracoder Okay, updated it but it seems they didn't even bump the version properly. :P
```
ckie@cookiemonster ~ -> /nix/store/*nvid*set*470*/bin/nv*gs -v

nvidia-settings:  version 460.84
  The NVIDIA X Server Settings tool.

  This program is used to configure the NVIDIA Linux graphics driver.
  For more detail, please see the nvidia-settings(1) man page.
  ckie@cookiemonster ~ -> whereis nvidia-settings
nvidia-settings: /nix/store/p16arl5ycsx98ic7gy73kmp0adsfdsgl-system-path/bin/nvidia-settings
ckie@cookiemonster ~ -> file /nix/store/p16arl5ycsx98ic7gy73kmp0adsfdsgl-system-path/bin/nvidia-settings
/nix/store/p16arl5ycsx98ic7gy73kmp0adsfdsgl-system-path/bin/nvidia-settings: symbolic link to /nix/store/d34ymlqc9wa56m3kzl4fh68avjmi4iw7-nvidia-settings-470.42.01/bin/nvidia-settings

```
