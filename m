From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.dvisvgm: texlive 2.8.1 -> upstream 2.11
Date: Mon, 30 Nov 2020 23:08:24 +0000
Message-ID: <105490.c736109778@nixpkgs.nixlore.dev>
In-Reply-To: <105490@nixpkgs.nixlore.dev>
References: <105490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105490#issuecomment-736109778
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure if this error is due to it being in `nix-shell` or not, but:

```
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/share/texmf-local/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/share/texmf-dist/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/share/texmf/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/texmf-local/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/texmf-dist/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/bin/texmf/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/share/texmf-local/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/share/texmf-dist/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/share/texmf/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/texmf-local/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/texmf-dist/web2c:/nix/store/f8skxd8hjzyh19l8r4pmvljb108m84nl-texlive-dvisvgm.bin-2.11/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
WARNING: map file ps2pk.map not found
WARNING: map file pdftex.map not found
WARNING: map file dvipdfm.map not found
WARNING: map file psfonts.map not found
WARNING: none of the default map files could be found
pre-processing DVI file (format version 2)
WARNING: PostScript header file tex.pro not found
WARNING: PostScript header file texps.pro not found
WARNING: PostScript header file special.pro not found
WARNING: PostScript header file color.pro not found
PostScript error: undefined in TeXDict
```
