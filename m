From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Thu, 11 May 2023 08:31:20 +0000
Message-ID: <230895.c1543568032@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1543568032
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not certain that `fc-cache -f` solves the problem. When I ran it, some codepoints rendered using a font different than I had expected.
> 
> Nerd Fonts was upgraded to 3.0.0 which has sweeping changes to what codepoints it places icons in, you may have caught that.

No, it's not just those code points. It's some English ones.
