From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Wed, 12 Apr 2023 06:32:33 +0000
Message-ID: <211672.c1504736439@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1504736439
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, if someone wants to package the croscore fonts, they are in these locations:
* https://github.com/googlefonts/Arimo/tree/main/fonts/vf
* https://github.com/googlefonts/cousine/tree/main/fonts/ttf/unhinted/variable_ttf
* https://github.com/googlefonts/tinos/tree/main/fonts/ttf/unhinted/variable_ttf

Not sure about unhinted vs hinted variable TTF, I think it's just Freetype's autohinting again. I'm not sure the autohinting is actually enabled by default on NixOS though so may be worth waiting for that to be resolved. (Edit: seems like it is, any non-hinted fonts are autohinted. The autohint=false config is disabling overriding the hinting of already-hinted fonts with the autohinting)
