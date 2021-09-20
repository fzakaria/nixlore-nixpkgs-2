From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rr-zen_workaround: init at 2020-09-22
Date: Mon, 20 Sep 2021 15:33:08 +0000
Message-ID: <138716.c923037919@nixpkgs.nixlore.dev>
In-Reply-To: <138716@nixpkgs.nixlore.dev>
References: <138716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138716#issuecomment-923037919
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no good around packaging kernel modules, but this worked well on my 21.05 NixOS that I'm using for development.
```
boot.extraModulePackages = [ config.boot.kernelPackages.rr-zen_workaround ];
```
(And I've been calling `modprobe zen_workaround` and `rmmod zen_workaround` as needed, but people can keep it loaded via `kernelModules`.)
