From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: init at 1.6.3
Date: Sat, 29 Apr 2023 10:43:13 +0000
Message-ID: <190921.c1528755386@nixpkgs.nixlore.dev>
In-Reply-To: <190921@nixpkgs.nixlore.dev>
References: <190921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190921#issuecomment-1528755386
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 is it good to merge now?

As a side note, I was wondering whether it would be worth it to go through the packages in the `node-packages.json` and try to repackage as much of them to use `buldNpmPackage`. That should reduce the time it takes to run the `node2Nix` codegen script.
