From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter build apk` fails
Date: Thu, 11 May 2023 21:19:52 +0000
Message-ID: <231247.c1544696023@nixpkgs.nixlore.dev>
In-Reply-To: <231247@nixpkgs.nixlore.dev>
References: <231247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231247#issuecomment-1544696023
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, have tried to run `flutter clean`, and deleted `~/.gradle` and `~/.cache/flutter`, but the result is still the same. Have failed to incorporate android-nixpkgs into the flutter-nix-hello-world project too. 

However rolling back nixpkgs to the previous flutter version lets me build apk again:
`  inputs.nixpkgs.url = "github:NixOS/nixpkgs?rev=a518c77148585023ff56022f09c4b2c418a51ef5";`
