From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 10:31:09 +0000
Message-ID: <210067.r1514141743@nixpkgs.nixlore.dev>
In-Reply-To: <210067@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#pullrequestreview-1514141743
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I can't test on darwin, but I still left some questions..

Everything seems to still work on Linux:

Result of `nixpkgs-review pr 210067` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- firmware-updater
- firmware-updater.debug
- fluffychat
- fluffychat.debug
- flutter
- flutter-unwrapped (flutterPackages.stable)
- flutter-unwrapped.cache (flutterPackages.stable.cache)
- flutter37
- flutter37-unwrapped (flutterPackages.v37)
- flutter37-unwrapped.cache (flutterPackages.v37.cache)
- hover
- yubioath-flutter
- yubioath-flutter.debug
