From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Fri, 06 Oct 2023 21:37:18 +0000
Message-ID: <154613.c1751429672@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1751429672
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Yes, I have `programs.cdemu.enable = true` and `users.users.pablo.extraGroups = [... "cdrom" ...]`

And:

```
❯ lsmod | grep vhba
vhba                   32768  1
scsi_mod              274432  3 vhba,libata,sr_mod
```

Not sure what this tells me though? Does that look OK?
