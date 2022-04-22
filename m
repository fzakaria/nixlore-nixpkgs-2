From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Fri, 22 Apr 2022 09:03:25 +0000
Message-ID: <166010.c1106215900@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1106215900
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would like to get this merged into 22.05.

That would be great :)  but it has to work on all platforms again for that.

> Enabling YubiKey for linux only as on darwin the issues that I described in an earlier reply persist
>
> I'm not sure if it could be merged like this, since removing YubiKey support for darwin users might not be welcomed.

That sounds like a big feature that shouldn't be removed.

> According to the [installation docs](https://github.com/keepassxreboot/keepassxc/blob/develop/INSTALL.md) apart from `qtx11extras`, `libxi`, and `libxtst` (for auto-type on X11) no additional libraries are needed on macOS

I don't understand, according to https://github.com/keepassxreboot/keepassxc/wiki/Set-up-Build-Environment-on-macOS you need more dependencies:
```
brew install qt5 argon2 botan qrencode asciidoctor readline minizip
```
