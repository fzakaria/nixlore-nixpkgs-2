From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio missing lsusb
Date: Fri, 17 Dec 2021 00:31:58 +0000
Message-ID: <151037.c996306702@nixpkgs.nixlore.dev>
In-Reply-To: <151037@nixpkgs.nixlore.dev>
References: <151037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151037#issuecomment-996306702
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @grnnja, could you test the PR by checking it out and running from that directory `NIX_PATH="nixpkgs=$PWD" NIXPKGS_ALLOW_UNFREE=1 nix-shell -p androidStudioPackages.stable`? (There should be an `android-studio` bin in path and also `usbutils` which includes `lsusb`)
