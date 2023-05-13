From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Sat, 13 May 2023 22:51:56 +0000
Message-ID: <230895.c1546764023@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1546764023
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not certain that `fc-cache -f` solves the problem. When I ran it, some codepoints rendered using a font different than I had expected.

this fixed nerdfonts not loading on kitty(this was causing to crash when opening with error message `fast_data_types.FreeTypeError: Failed to load face from path: /run/current-system/sw/share/fonts/truetype/NerdFonts/JetBrains Mono Regular Nerd Font Complete Mono.ttf with error: cannot open resource`) and konsole(probably all programs too)
