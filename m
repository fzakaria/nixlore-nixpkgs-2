From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 05:00:46 +0000
Message-ID: <114510.c789430914@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789430914
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, I should have made it clear that they shouldn't be expected to be equivalent, but at the current time, I would have assumed them to be equivalent. Since `pkgsSatic` is using musl, `pkgsMusl.pkgsStatic` to me should get to the same end result.

I'm wondering what are the differences in semantics that makes (the current implementation details heavy) `pkgsStatic` not be equivalent to `pkgsMusl.pkgsStatic`. Why is `pkgsMusl.pkgStatic` more broken?
