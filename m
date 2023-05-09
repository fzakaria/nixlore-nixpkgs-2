From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [suggestion/idea]: would it be better to base not on stdenv but on one that is based on llvm/clang?
Date: Tue, 09 May 2023 10:03:51 +0000
Message-ID: <230829.c1539838277@nixpkgs.nixlore.dev>
In-Reply-To: <230829@nixpkgs.nixlore.dev>
References: <230829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230829#issuecomment-1539838277
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paveloom Ah, of course, thanks for the enlightenment!
It's actually best like that as I now understand, because it allows for custom overrides on the package level which otherwise wouldn't work...
Also I noticed that they use a heavily patched llvm anyway, so significant parts of the `llvm sdenv` can't be used anyway.

Cheers, closing...
