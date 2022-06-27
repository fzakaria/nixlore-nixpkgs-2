From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DejaVu fonts take priority on Noto Color Emoji
Date: Mon, 27 Jun 2022 07:56:56 +0000
Message-ID: <172412.c1167011963@nixpkgs.nixlore.dev>
In-Reply-To: <172412@nixpkgs.nixlore.dev>
References: <172412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172412#issuecomment-1167011963
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's why this is happening, it seems.
[These options](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=fonts.fontconfig.defaultFonts.) set the defaults in fontconfig configuration in a way that is not trivial to override.
I simply set them all to empty and made sure I have my own config.
