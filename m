From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Fri, 22 Apr 2022 07:04:04 +0000
Message-ID: <169693.c1106078431@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1106078431
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `bootctl status` Just Works:

```
$ bootctl --path=/boot status |& head -n3
System:
     Firmware: UEFI 2.70 (American Megatrends 5.17)
  Secure Boot: disabled (setup)
...
```

> $ bootctl --path /boot status
> Failed to read "/boot/EFI/systemd": Permission denied
> Failed to open "/boot/loader/loader.conf": Permission denied

That looks problematic. Do you know why it's not accessible for you?
