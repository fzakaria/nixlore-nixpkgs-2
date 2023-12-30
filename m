From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 23:35:44 +0000
Message-ID: <257733.c1872626433@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872626433
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I also found a fix by adding `-Djava.awt.headless=true` to the JVM args. What do you think better suited ?

I tried that, and it got rid of the linker error, but it still tried to open a browser window.
And as I said, it appears the app is meant to be usable in non-headless mode, so I would suggest defaulting to that for the package.
