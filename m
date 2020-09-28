From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: 1.20200601 -> 1.20200902
Date: Mon, 28 Sep 2020 00:38:53 +0000
Message-ID: <98429.c699712565@nixpkgs.nixlore.dev>
In-Reply-To: <98429@nixpkgs.nixlore.dev>
References: <98429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98429#issuecomment-699712565
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it prevents building on x86. I can open another issue/PR about this.
> 
> I just noticed it here, because building it for reviewing on x86 requires setting `allowUnsupportedSystem` and this package doesn't really build anything.
> 
> This package is also also on other architectures, if you want to access these files, e.g. to serve them via PXE or just to copy them onto an SD card for a raspberry pi.

Right, I did `NIXPKGS_ALLOW_UNSUPPORTED=1 nix-build ...`
