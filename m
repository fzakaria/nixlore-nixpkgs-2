From: "janfrode" <janfrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perlPackages.XMLLibXSLT` fails on M1 Mac
Date: Fri, 25 Mar 2022 20:49:36 +0000
Message-ID: <162390.c1079423831@nixpkgs.nixlore.dev>
In-Reply-To: <162390@nixpkgs.nixlore.dev>
References: <162390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162390#issuecomment-1079423831
X-GitHub-Login: janfrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I switched to nixpkgs-unstable, and there I can build the full texlive.combined.scheme-full:

```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
nix-shell -p texlive.combined.scheme-full
```
