From: "yaqwsx" <yaqwsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 14 Nov 2023 13:47:37 +0000
Message-ID: <249464.c1810235744@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1810235744
X-GitHub-Login: yaqwsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried building the package, but I am unsure if I use Nix correctly. I run into two problems:
- when I run `./result/bin/pcbnew` I get `Could not determine wxPython version. Python plugins will not be available.`
- I also struggle to find the `kikit` executable.

Once I build the package, how can I install it to test it properly? I also noticed that this package builds KiKit 1.3.0, however, 1.4.0 is the most recent release.
