From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: super-slicer 3D rendering broken in unstable
Date: Fri, 30 Sep 2022 01:23:21 +0000
Message-ID: <193135.c1262997050@nixpkgs.nixlore.dev>
In-Reply-To: <193135@nixpkgs.nixlore.dev>
References: <193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193135#issuecomment-1262997050
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think option 2, but with an option added to the wxwidgets derivation  for enabling/disabling EGL support, and overriding wxwidgets in all-packages.nix for only those packages that have problems.

Or if we want to be more conservative for now, only enabling it for packages that have confirmed support like kicad.

Or we could add a package variant `wxwidgets-egl` to make the intention clearer. On the other hand this is likely a temporary problem. I'd still prefer this.
