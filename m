From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications installed via nix-env crashes outside nixos
Date: Wed, 08 Jul 2020 18:31:59 +0000
Message-ID: <92579.c655685093@nixpkgs.nixlore.dev>
In-Reply-To: <92579@nixpkgs.nixlore.dev>
References: <92579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92579#issuecomment-655685093
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose, one could set up a local overlay to append `"--with-baseconfigdir=${placeholder"out"}/etc/fonts"` to the `configureFlags`.
