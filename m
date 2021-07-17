From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenv.hostPlatform != stdenv.buildPlatform` ----> `stdenv.isCrossCompiling`
Date: Sat, 17 Jul 2021 14:43:03 +0000
Message-ID: <130349.c881909241@nixpkgs.nixlore.dev>
In-Reply-To: <130349@nixpkgs.nixlore.dev>
References: <130349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130349#issuecomment-881909241
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically it (x86-64 to i686) is cross-compilation, but indeed it might be handy to handle that differently, because the binaries can run on 64-bit platforms.

Otherwise, this might be nice to have to make intentions more explicit.
