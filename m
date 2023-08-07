From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 08:33:32 +0000
Message-ID: <247542.c1667432541@nixpkgs.nixlore.dev>
In-Reply-To: <247542@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#issuecomment-1667432541
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, there is still a problem for jextract working. Running `jextract empty.h` just prints a "null" to stdout/stderr, then exits 4.

I have tested, the error only occurs if we use nix `java` to run the `.jar`, if we use `./build/jextract/bin/java` to run it, there are no errors anymore. Also, `./build/jextract` directory has the same files as the official release.

What is the best practice to install this directory?
