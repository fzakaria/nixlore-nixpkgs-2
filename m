From: "ctittel" <ctittel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Fri, 30 Sep 2022 16:12:41 +0000
Message-ID: <188719.c1263763669@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1263763669
X-GitHub-Login: ctittel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also the edgetpu-compiler, which is already wrapped: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix

Maybe wrapping libedgetpu would be pretty similar (unpacking the deb and copying the files to the correct output loaction), plus the udev stuff
