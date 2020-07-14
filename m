From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: set explicit --enable-libass
Date: Tue, 14 Jul 2020 07:44:12 +0000
Message-ID: <92839.c658025758@nixpkgs.nixlore.dev>
In-Reply-To: <92839@nixpkgs.nixlore.dev>
References: <92839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92839#issuecomment-658025758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you are saying that only adding the dependency to the inputs:

https://github.com/NixOS/nixpkgs/blob/3b2b3f7c535006f8a6a1c79a2a41601f68ba7e6b/pkgs/development/libraries/ffmpeg/generic.nix#L171-L174

Doesn't make ffmpeg compile with this feature, unless the `--enable-libass` flag is explicitly given?
