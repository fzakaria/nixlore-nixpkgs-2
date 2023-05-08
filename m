From: "camoles" <camoles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.emulateApp is bringing very old revisions of android images
Date: Mon, 08 May 2023 16:40:10 +0000
Message-ID: <226133.c1538704443@nixpkgs.nixlore.dev>
In-Reply-To: <226133@nixpkgs.nixlore.dev>
References: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133#issuecomment-1538704443
X-GitHub-Login: camoles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming here that the root problem that led me to open this issue was completely unrelated to my initial suspicion that the nix-packaged android emulator was bringing outdated images. I checked and the images brought by android-studio and by the nix-packaged emulator were exactly the same build for the cases I tested. Furthermore, I solved my problem and the solution had nothing to do with problems in the nix-packaged emulator.

I still have (another) of my tests that works on android-studio emulator but breaks on androidenv.emulateApp, but that have nothing to do with what I reported on this issue, so for now I am closing this one as my initial suspicions were completely wrong.
