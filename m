From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 12:08:08 +0000
Message-ID: <221419.c1471836902@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471836902
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...granted, that doesn't explain the mingw64 reproducer given above, and it doesn't explain why we're seeing 2023 dates rather than the one from 1980; so that doesn't really explain the behavior as a whole at all.

On the other hand, it _does_ establish an argument for why it'd be appropriate to have `buildGoModule`, `buildGoPackage`, &c. explicitly set `SOURCE_DATE_EPOCH=0`.
