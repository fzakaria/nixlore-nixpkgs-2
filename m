From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications installed via nix-env crashes outside nixos
Date: Wed, 08 Jul 2020 18:37:01 +0000
Message-ID: <92579.c655687488@nixpkgs.nixlore.dev>
In-Reply-To: <92579@nixpkgs.nixlore.dev>
References: <92579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92579#issuecomment-655687488
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it seems like there is no need to change anything. Looking at this:

https://github.com/NixOS/nixpkgs/blob/1ceecdd109d0c30fd48fc6af295d9c8b05d6c6c6/pkgs/development/libraries/fontconfig/config-compat.patch#L18-L25

One only needs to create `/etc/fonts/2.11/fonts.conf` (probably by copying from `${fontconfig.out}/etc/fonts`)
