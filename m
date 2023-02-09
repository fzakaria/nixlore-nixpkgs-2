From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.48.0 -> 0.49.1
Date: Thu, 09 Feb 2023 22:56:03 +0000
Message-ID: <213681.c1424948062@nixpkgs.nixlore.dev>
In-Reply-To: <213681@nixpkgs.nixlore.dev>
References: <213681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213681#issuecomment-1424948062
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the darwin error:

> source > unpacking source archive /private/tmp/nix-build-source.drv-0/v0.49.1.tar.gz
> navidrome-ui> sandbox-exec: pattern serialization length 94242 exceeds maximum (65535)

This is https://github.com/NixOS/nix/issues/4119

I'm guessing this is because there are more files in the archive, because I added the dev dependencies.
