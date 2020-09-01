From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 12:57:04 +0000
Message-ID: <96697.c684832444@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-684832444
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it's not very clean but if it's the only way I would add another option, off by default because it can be quite expensive if there are a lot of fonts installed.

If we are adding more options to this module we may also have to rename 
```
fonts.enableFontdir → fonts.fontDir.enable
fonts.fontDir.decompressFonts
```
