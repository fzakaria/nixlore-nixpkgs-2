From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation package sets should be named based on the platform config
Date: Tue, 15 Jun 2021 14:24:13 +0000
Message-ID: <126949.c861544190@nixpkgs.nixlore.dev>
In-Reply-To: <126949@nixpkgs.nixlore.dev>
References: <126949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126949#issuecomment-861544190
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A platform is more than a triple.  e.g. `remarkable1` and `remarkable2` are both `armv7l-unknown-linux-gnueabihf`, but both need different GCC flags and kernel configuration.

We should come up with some better naming scheme for platform examples, though.  In particular, most of our platform examples assume Linux, but this should be explicitly specified because Linux isn't the only operating system you can run on e.g. a Raspberry Pi.
