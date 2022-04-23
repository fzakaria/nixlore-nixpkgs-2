From: "wernerb" <wernerb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 11:18:04 +0000
Message-ID: <169693.c1107454839@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107454839
X-GitHub-Login: wernerb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a brand new installation I can confirm this. after doing a `nixos-rebuild boot` I get the following error as well:

```
[root@rpi2:/home/werner]# bootctl --path=/boot updateoot update  
Source file "/nix/store/h5k31zlk8j216523prxwwqxn8bdlakpl-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi" does not carry version information!
Source file "/nix/store/h5k31zlk8j216523prxwwqxn8bdlakpl-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi" does not carry version information!
```
