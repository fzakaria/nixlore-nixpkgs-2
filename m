From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Sat, 04 Jul 2020 14:39:31 +0000
Message-ID: <90705.c653773894@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-653773894
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one option might be to set all the Noto Sans fonts as fallbacks to Noto Sans, similar to what this fontconfig does:
https://github.com/nuew/rc/blob/ddc70c6a00a9b008bccd0fd1b06d1876c04405cc/.config/fontconfig/fonts.conf#L46

edit: or to combine them, like was done in fontconfig-ultimate: https://github.com/bohoomil/fontconfig-ultimate/blob/master/fontconfig_patches/fonts-settings/65-noto-sans.conf
