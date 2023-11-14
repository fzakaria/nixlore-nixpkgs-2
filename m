From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycyphal & python3Packages.pyuavcan: init pycyphal at 1.15.2 & deprecate pyuavcan
Date: Tue, 14 Nov 2023 11:27:48 +0000
Message-ID: <249535.c1810028907@nixpkgs.nixlore.dev>
In-Reply-To: <249535@nixpkgs.nixlore.dev>
References: <249535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249535#issuecomment-1810028907
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this was not going to make 23.11, so I haven't tested it as of late, but last time the error was because of the deprecation warning. Maybe it needs a bit more love to make the deprecation warning work? Or we could keep both packages for now and then deprecate pyuavcan on 24.05.
