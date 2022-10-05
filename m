From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perlPackages.XMLLibXSLT` fails on M1 Mac
Date: Wed, 05 Oct 2022 17:18:13 +0000
Message-ID: <162390.c1268713324@nixpkgs.nixlore.dev>
In-Reply-To: <162390@nixpkgs.nixlore.dev>
References: <162390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162390#issuecomment-1268713324
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed on both 22.05 and unstable:

`nix shell github:NixOS/nixpkgs/nixpkgs-22.05-darwin#perl534Packages.XMLLibXSLT`
