From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 channel advances before thunderbird is built
Date: Sun, 29 Nov 2020 09:51:13 +0000
Message-ID: <104678.c735368309@nixpkgs.nixlore.dev>
In-Reply-To: <104678@nixpkgs.nixlore.dev>
References: <104678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104678#issuecomment-735368309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look right, thunderbird isn't a blocking package for `nixos-*` channels.  They still wait for builds to finish so mostly you should be OK, but if such a package fails for some reason...  and that may happen even "randomly" &ndash; cross-ref e.g. https://github.com/NixOS/nixpkgs/issues/103070#issuecomment-735072523
