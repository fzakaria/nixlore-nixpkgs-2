From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Thu, 15 Oct 2020 16:11:51 +0000
Message-ID: <100086.c709432029@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-709432029
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Mathnerd314,
do you mean modification of the global environment, triggered by texlive installation? The `fonts.fonts` solution is NixOS-specific, how would one go about it on a non-NixOS system?

Thanks

_Aside: I tried skimming through fontconfig manuals in search for environment variables to modify search paths at runtime but had no luck_
