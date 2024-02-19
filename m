From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 19 Feb 2024 16:20:53 +0000
Message-ID: <241534.c1952806733@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1952806733
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I used this procedure (taken from a comment in my config so I don't forget it myself):
> 
> (…)
> 
> Hope this helps!

It absolutely did, thank you @SFrijters.
I did end up with a few extra files after cleaning up old files. These have a recent timestamp, i'm not sure what they are¹, but sharing them in case someone else ends up in a similar situation:
```
-rwxr-xr-x 1 root root   80 Feb 14 15:06 pieeprom.sig
-rwxr-xr-x 1 root root 512K Feb 14 15:06 pieeprom.upd
-rwxr-xr-x 1 root root  86K Feb 14 15:06 recovery.bin
-rwxr-xr-x 1 root root  98K Feb 14 15:06 vl805.bin
-rwxr-xr-x 1 root root   80 Feb 14 15:06 vl805.sig
```
None of these are built by the `config.sdImage.firmwarePartitionContents` attribute, as they are not in my `./result` directory.
1. They might from an attempt at switching to systemd-boot, a few days ago.
