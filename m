From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Tue, 10 Nov 2020 05:52:16 +0000
Message-ID: <103195.c724472052@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-724472052
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello world segfaults after calling init in `libgcc_s.so.1`: https://gist.github.com/4966fe9d0d91260e54504b98997370fd

Unsurprisingly compiling with `gcc -static` works.
