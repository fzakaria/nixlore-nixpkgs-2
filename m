From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11/extensions/XInput2.h
Date: Thu, 29 Sep 2022 21:01:02 +0000
Message-ID: <193573.c1262810998@nixpkgs.nixlore.dev>
In-Reply-To: <193573@nixpkgs.nixlore.dev>
References: <193573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193573#issuecomment-1262810998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's there already:
```
$ nix build -f. xorg.libXi.dev
$ ls -l result-dev/include/X11/extensions/XInput2.h
```
