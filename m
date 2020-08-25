From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspectj: 1.5.2 -> 1.9.6
Date: Tue, 25 Aug 2020 09:31:59 +0000
Message-ID: <96209.c679916224@nixpkgs.nixlore.dev>
In-Reply-To: <96209@nixpkgs.nixlore.dev>
References: <96209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96209#issuecomment-679916224
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note though that this derivation needs work, because it is impure. E.g., it requires `/bin/sh` to be available.

@danieldk Is this because of the usage of `$SHELL` in `builder.sh`? Or because `builder.sh` has no shebang? What other things in this derivation make it impure?
