From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.3 initrd.network.ssh Dropbear does not find SSH host key
Date: Tue, 11 Aug 2020 13:51:27 +0000
Message-ID: <95166.c671959510@nixpkgs.nixlore.dev>
In-Reply-To: <95166@nixpkgs.nixlore.dev>
References: <95166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95166#issuecomment-671959510
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a screenshot of the boot sequence:
![boot sequence](https://i.imgur.com/Sqmx8MK.jpg)

I also added this line to my configuration:
```
  boot.initrd.availableKernelModules = [ "igb" ];
```
as suggested by [this nixos wiki entry about luks+ssh](https://nixos.wiki/wiki/Remote_LUKS_Unlocking)

I tried the path as absolute and relative, with and without quotes and had the same outcome. Issue #17927 might be related.
