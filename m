From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: makeWrapper doesn't cross compile to windows
Date: Thu, 27 Jul 2023 17:05:00 +0000
Message-ID: <245615.c1654024085@nixpkgs.nixlore.dev>
In-Reply-To: <245615@nixpkgs.nixlore.dev>
References: <245615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245615#issuecomment-1654024085
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey. I wish someone replied to my comments before this got merged. @Mindavi. Has this been tested on windows? I would rather have a package that fails to build for windows vs a package that builds for windows but doesn't function correctly.

The only wrapped binary is the freetype-config in the dev output. -config binaries should be avoided because they break cross-compilation, instead pkg-config should be used.
