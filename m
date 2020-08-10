From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: "flutter run" works but "flutter build apk" fails
Date: Mon, 10 Aug 2020 12:04:11 +0000
Message-ID: <95071.c671315049@nixpkgs.nixlore.dev>
In-Reply-To: <95071@nixpkgs.nixlore.dev>
References: <95071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95071#issuecomment-671315049
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not. However I switched to the `shell.nix` in your example https://github.com/babariviere/flutter-nix-hello-world   and that does seem to work (Even after `niv update nixpkgs` to the latest master)..


I wonder what's so different about it compared to my shell.nix? They look pretty similar except for you using `composeAndroidPackages` vs me using `androidPkgs_9_0.androidsdk`
