From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using `python.withPackages` overrides are lost.
Date: Thu, 03 Feb 2022 11:25:59 +0000
Message-ID: <157958.c1028888516@nixpkgs.nixlore.dev>
In-Reply-To: <157958@nixpkgs.nixlore.dev>
References: <157958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157958#issuecomment-1028888516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interpreter has a `passthru`. When you use `withPackages` or `buildEnv`, you get a different derivation. While some of the `passthru` items from the interpreter are part of this one, apparently not everything is. One can ask the question whether it should.
