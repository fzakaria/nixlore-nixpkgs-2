From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package pcmemtest
Date: Sat, 12 Feb 2022 11:25:21 +0000
Message-ID: <156884.c1037157160@nixpkgs.nixlore.dev>
In-Reply-To: <156884@nixpkgs.nixlore.dev>
References: <156884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156884#issuecomment-1037157160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I sadly have no experience with hooking stuff into our bootloader.

>  the selecting of 32 or 64 bit could maybe be done by detecting the build target?

Looking at `stdenv.hostPlatform.system` could be helpful, if that decision is at all required.
