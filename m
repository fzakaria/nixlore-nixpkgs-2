From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Sun, 15 Nov 2020 02:56:09 +0000
Message-ID: <101813.c727319685@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-727319685
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have #103779 open which fixes the issue. It just moves `AdobeBlank-Regular.ttf` to a separate output ( `google-fonts.adobeBlank` ).

I took a look at `fontconfig` and it's seems like the deeper issue is that there is a really inefficient search system for font families and fallback symbols; but that's a can of worms that is harder to solve.
