From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Sun, 07 May 2023 18:54:54 +0000
Message-ID: <173948.c1537516633@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1537516633
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 23.05,

I had to manually disable the generic ext linux with:
```
boot.loader.generic-extlinux-compatible.enable = false;
```

Commeting it out was not sufficient.
