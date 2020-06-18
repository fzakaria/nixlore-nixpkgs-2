From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Thu, 18 Jun 2020 07:21:16 +0000
Message-ID: <90705.c645830964@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-645830964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me with DejaVu Sans (installed through `fonts.enableDefaultFonts = true` NixOS option and likely matched by being set as default sans serif font through `fonts.fontconfig.defaultFonts.sansSerif` option):

![image](https://user-images.githubusercontent.com/705123/84989541-1ff0f900-b144-11ea-8ad7-dad3f78ae56d.png)

Also Type1 fonts are disabled by default, see `fonts.fontconfig.allowType1` option.
