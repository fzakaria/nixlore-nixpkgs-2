From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts: switch to variable fonts
Date: Sat, 16 Apr 2022 17:37:41 +0000
Message-ID: <166953.c1100716207@nixpkgs.nixlore.dev>
In-Reply-To: <166953@nixpkgs.nixlore.dev>
References: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953#issuecomment-1100716207
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, Light/LightItalic should be in the extra package IMO, and the main package should be limited to `{Regular,Bold,Italic,BoldItalic}`. Those are the ["Microsoft 4 styles"](https://docs.microsoft.com/en-us/office/vba/api/excel.font.fontstyle), and the split is also what Debian does ([core](https://packages.debian.org/sid/all/fonts-noto-core/filelist) [extra](https://packages.debian.org/sid/all/fonts-noto-extra/filelist)). Looking at https://github.com/NixOS/nixpkgs/pull/31543#issuecomment-392394764 it seems Light was included in noto-fonts only because it was available in the 2016 git snapshot.

It's only a 1M difference though, not sure if important. 58M and 59M are both close to the current 60M.
