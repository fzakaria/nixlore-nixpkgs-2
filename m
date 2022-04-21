From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Thu, 21 Apr 2022 17:44:42 +0000
Message-ID: <168816.c1105512645@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1105512645
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would much prefer a composable approach. Like, we could have separate derivations, one for each programming language

Fully agreed, this would be the ideal outcome for me as well.

> As you can see by it, it needed a huge amount of patches and it was by far one of the most complex derivations I have ever seen in `nixpkgs`.

Oof, yeah, fair enough. I was worried it might be like this, since when I looked into building TruffleRuby from source myself the build system seemed deeply nix-unfriendly.

> Also, I probably need to eventually create a GraalVM team to maintain the GraalVM packages, and also get some help in writing proper documentation, fixing the issues, etc.

The amount of time I can commit to this will be variable, but there are definitely a few issues I would love to help with (right now, primarily TruffleRuby C extensions (as mentioned above) and native-image debug info, which also appears to be broken in an unusual way).

EDIT: It might be useful to have a GraalVM-specific channel on the Matrix space, if we can do that.
