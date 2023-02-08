From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 16:52:48 +0000
Message-ID: <215324.c1422933908@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#issuecomment-1422933908
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really like [PEP 634](https://peps.python.org/pep-0634/) if you have not figured out it yet laughing

we like it too! after some discussion on matrix we tried to make the switch to python 3.11, but that would require giving up python3Minimal for the environment so we ultimately didn't do it. switching to !Minimal is a good jump in closure size (and if we include the tests of markdown-it it's a *huge* jump in build closure size)

is it worth doing anyway? no idea. it would give us match statements and `Self` types though.
