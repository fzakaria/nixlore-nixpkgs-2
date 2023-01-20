From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Fri, 20 Jan 2023 23:06:17 +0000
Message-ID: <201574.c1399054890@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1399054890
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on this and was able to build the embedded engine on host but not inside of Nix. Yesterday, I managed to pull all dependencies and "lock" them in with Nix. Currently working on trying to build the actual engine in Nix.

[My Nix files for Flutter's Engine](https://github.com/ExpidusOS/sdk/tree/refactor/pkgs/development/misc/flutter-engine)
