From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: explicit reference to the gawk package
Date: Mon, 04 Jan 2021 01:54:23 +0000
Message-ID: <106751.c753718113@nixpkgs.nixlore.dev>
In-Reply-To: <106751@nixpkgs.nixlore.dev>
References: <106751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106751#issuecomment-753718113
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it figured out why awk was previously available, but isn't anymore? it seems that whatever broke this also broke it on 20.09. (now backporting the change)
```
[release-20.09 c5c6009fb43] nixos/sd-image: explicit reference to the gawk package
 Author: Matej Urbas <matej.urbas@gmail.com>
 Date: Sat Dec 12 15:23:04 2020 +0000
 1 file changed, 1 insertion(+), 1 deletion(-)
```
