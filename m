From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zrythm: crashes on startup
Date: Wed, 21 Dec 2022 12:39:13 +0000
Message-ID: <184839.c1361263248@nixpkgs.nixlore.dev>
In-Reply-To: <184839@nixpkgs.nixlore.dev>
References: <184839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184839#issuecomment-1361263248
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, after testing this I still seem to be getting crashes on attempting to run it as `nix run nixpkgs/nixos-22.11#zrythm`, but perhaps that isn't enough. So I tried simply doing `nix run nixpkgs/master#zrythm`, and the error does indeed go away.
