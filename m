From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 23:46:50 +0000
Message-ID: <146765.c974922091@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974922091
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m running macOS 12.0.1. I got the same results on an M1 Max as well as an x86_64 Mac. Xcode is the latest version from the App Store.

Edit: I also got the same results on an x86_64 Mac running macOS 11.6. I believe it also has Xcode 13.1 from the App Store. Interestingly, it does work with Python 3.10 from MacPorts. That’s interesting.

Edit 2: It also works using Python 3.10 from Nix. The version of Python in Xcode is 3.8. The default Python in nixpkgs-unstable is 3.9.
