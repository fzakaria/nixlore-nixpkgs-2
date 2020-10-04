From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handling of TeX-packages needs abstraction or better documentation
Date: Sun, 04 Oct 2020 22:46:09 +0000
Message-ID: <99592.c703326704@nixpkgs.nixlore.dev>
In-Reply-To: <99592@nixpkgs.nixlore.dev>
References: <99592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99592#issuecomment-703326704
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To install memoir it should be just like in the guide,
```Nix
with pkgs;
texlive.combine {
  inherit (texlive) scheme-small memoir;
}
```
> Although memoir is contained in TL, it cannot be found using https://search.nixos.org/packages?query=memoir.

I filed a bug for that: https://github.com/NixOS/nixos-search/issues/202
