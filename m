From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails when / is tmpfs
Date: Sat, 19 Dec 2020 22:54:16 +0000
Message-ID: <94210.c748536115@nixpkgs.nixlore.dev>
In-Reply-To: <94210@nixpkgs.nixlore.dev>
References: <94210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94210#issuecomment-748536115
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue on `2.4pre20201201_5a6ddb3` with the following mount:
`tmpfs on /mnt type tmpfs (rw,relatime)`

```
fileSystems."/" =
    { device = "tmpfs";
      fsType = "tmpfs";
    };
```
