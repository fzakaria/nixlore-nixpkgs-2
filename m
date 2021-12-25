From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeDesktopItem files aren't executable
Date: Sat, 25 Dec 2021 04:52:41 +0000
Message-ID: <152059.c1000974880@nixpkgs.nixlore.dev>
In-Reply-To: <152059@nixpkgs.nixlore.dev>
References: <152059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152059#issuecomment-1000974880
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure who best to ping, pinging a few people who have touched pkgs/build-support/make-desktopitem/default.nix, hope this is okay.

Happy to PR a fix if this sounds okay to implement. Not sure this actually counts as a problem since the real problem might be more that xdg-open shouldn't need to work correctly running under some random app's FHS sandbox.

@necessarily-equal @flokli @LogicalOverflow
