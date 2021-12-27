From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeDesktopItem files aren't executable
Date: Mon, 27 Dec 2021 07:53:04 +0000
Message-ID: <152059.c1001405164@nixpkgs.nixlore.dev>
In-Reply-To: <152059@nixpkgs.nixlore.dev>
References: <152059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152059#issuecomment-1001405164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think marking files produced with `makeDesktopItem` executable is fine but I would be wary of making random files executable. The Nautilus CVE mentioned in https://unix.stackexchange.com/questions/373239/what-is-the-advantage-of-desktop-files-without-executable-bit-set appears to be fixed (the desktop file is listed using file name, not the `Name` key from the file) but who knows what else can go wrong.
